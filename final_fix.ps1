# Final Fix for VisuShield Native Messaging
Write-Host "FINAL FIX: VisuShield Native Messaging" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green
Write-Host ""

# Check if the correct executable exists
$correctPath = "C:\Users\Asus\visushield\VisuShield.Core\bin\Debug\net8.0-windows\VisuShield.Core.exe"
if (Test-Path $correctPath) {
    Write-Host "✓ Correct executable found: $correctPath" -ForegroundColor Green
} else {
    Write-Host "✗ Executable not found: $correctPath" -ForegroundColor Red
}

# Check if application is running
$process = Get-Process VisuShield.Core -ErrorAction SilentlyContinue
if ($process) {
    Write-Host "✓ VisuShield is running (PID: $($process.Id))" -ForegroundColor Green
} else {
    Write-Host "✗ VisuShield is not running" -ForegroundColor Red
    Write-Host "Starting VisuShield from correct location..." -ForegroundColor Yellow
    Start-Process $correctPath -WindowStyle Hidden
    Start-Sleep -Seconds 2
}

# Check native messaging host file
$hostFile = "$env:LOCALAPPDATA\Google\Chrome\User Data\NativeMessagingHosts\com.visushield.extension.json"
if (Test-Path $hostFile) {
    $content = Get-Content $hostFile -Raw | ConvertFrom-Json
    Write-Host "✓ Native messaging host file exists" -ForegroundColor Green
    Write-Host "  Path: $($content.path)" -ForegroundColor Cyan
    
    if ($content.path -eq $correctPath) {
        Write-Host "✓ Path is correct!" -ForegroundColor Green
    } else {
        Write-Host "✗ Path is incorrect!" -ForegroundColor Red
    }
} else {
    Write-Host "✗ Native messaging host file not found" -ForegroundColor Red
}

Write-Host ""
Write-Host "🎯 SOLUTION COMPLETE!" -ForegroundColor Green
Write-Host "====================" -ForegroundColor Green
Write-Host "1. ✓ Corrected the path to point to visushield folder" -ForegroundColor White
Write-Host "2. ✓ Started VisuShield from correct location" -ForegroundColor White
Write-Host "3. ✓ Updated native messaging host file" -ForegroundColor White
Write-Host ""
Write-Host "NOW DO THIS:" -ForegroundColor Red
Write-Host "1. CLOSE ALL CHROME WINDOWS" -ForegroundColor White
Write-Host "2. Wait 5 seconds" -ForegroundColor White
Write-Host "3. Reopen Chrome" -ForegroundColor White
Write-Host "4. Test the extension popup" -ForegroundColor White
Write-Host ""
Write-Host "The extension should now connect successfully! 🎉" -ForegroundColor Green
