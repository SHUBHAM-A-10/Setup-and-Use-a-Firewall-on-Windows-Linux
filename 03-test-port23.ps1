param(
    [string]$TargetAddress = "127.0.0.1",
    [int]$Port = 23,
    [int]$TimeoutMilliseconds = 3000
)

Write-Host "Testing TCP connection to ${TargetAddress}:$Port ..."
$client = [System.Net.Sockets.TcpClient]::new()
try {
    $async = $client.BeginConnect($TargetAddress, $Port, $null, $null)
    $connected = $async.AsyncWaitHandle.WaitOne($TimeoutMilliseconds, $false)

    if (-not $connected) {
        Write-Output "RESULT: TIMEOUT after ${TimeoutMilliseconds} ms."
        Write-Output "Interpretation: connection did not complete. This alone does not prove the firewall caused the result."
    } else {
        $client.EndConnect($async)
        if ($client.Connected) {
            Write-Output "RESULT: CONNECTED to ${TargetAddress}:$Port."
            Write-Output "Interpretation: TCP connection succeeded; investigate rule scope/profile and test path."
        }
    }
}
catch {
    Write-Output "RESULT: CONNECTION FAILED - $($_.Exception.Message)"
    Write-Output "Interpretation: failure may be due to firewall filtering, no listening service, routing, or another control."
}
finally {
    $client.Close()
}
