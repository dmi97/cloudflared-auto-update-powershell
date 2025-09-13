# Try to update cloudflared and capture output
cloudflared update 2>&1 | Write-Output

# Wait for the service to stop
$timeout = 30
$elapsed = 0
while ((Get-Service -Name "Cloudflared").Status -ne 'Stopped' -and $elapsed -lt $timeout) {
    Start-Sleep -Seconds 1
    $elapsed++
}

# Start the service if stopped, otherwise log that no update was applied.
if ((Get-Service -Name "Cloudflared").Status -eq 'Stopped') {
    Start-Service -Name "Cloudflared"
    Write-Output "Cloudflared has been updated and the service restarted."
} else {
    Write-Output "No update applied; Cloudflared service still running."
}
