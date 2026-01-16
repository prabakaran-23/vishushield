# Test VisuShield Connection
Write-Host "Testing VisuShield Connection..." -ForegroundColor Green

# Check if app is running
$process = Get-Process VisuShield.Core -ErrorAction SilentlyContinue
if ($process) {
    Write-Host "✓ VisuShield is running (PID: $($process.Id))" -ForegroundColor Green
} else {
    Write-Host "✗ VisuShield is not running" -ForegroundColor Red
    Write-Host "Starting VisuShield..." -ForegroundColor Yellow
    Start-Process "VisuShield.Core\bin\Release\net8.0-windows\VisuShield.Core.exe" -WindowStyle Hidden
    Start-Sleep -Seconds 3
}

# Check host file
$hostFile = "$env:LOCALAPPDATA\Google\Chrome\User Data\NativeMessagingHosts\com.visushield.extension.json"
if (Test-Path $hostFile) {
    Write-Host "✓ Native messaging host file exists" -ForegroundColor Green
} else {
    Write-Host "✗ Native messaging host file not found" -ForegroundColor Red
}

Write-Host ""
Write-Host "SOLUTION:" -ForegroundColor Red
Write-Host "1. CLOSE ALL CHROME WINDOWS" -ForegroundColor White
Write-Host "2. Wait 5 seconds" -ForegroundColor White
Write-Host "3. Reopen Chrome" -ForegroundColor White
Write-Host "4. Go to chrome://extensions/" -ForegroundColor White
Write-Host "5. Click 'Reload' on VisuShield extension" -ForegroundColor White
Write-Host "6. Test extension popup" -ForegroundColor White
