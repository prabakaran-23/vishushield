# Debug Native Messaging Issues
Write-Host "VisuShield Native Messaging Debug" -ForegroundColor Green
Write-Host "=================================" -ForegroundColor Green
Write-Host ""

# Check 1: Host file exists and is valid
Write-Host "1. Checking native messaging host file..." -ForegroundColor Yellow
$hostFile = "$env:LOCALAPPDATA\Google\Chrome\User Data\NativeMessagingHosts\com.visushield.extension.json"
if (Test-Path $hostFile) {
    Write-Host "   ✓ Host file exists" -ForegroundColor Green
    $content = Get-Content $hostFile -Raw | ConvertFrom-Json
    Write-Host "   Path: $($content.path)" -ForegroundColor Cyan
    Write-Host "   Allowed origins: $($content.allowed_origins -join ', ')" -ForegroundColor Cyan
} else {
    Write-Host "   ✗ Host file not found" -ForegroundColor Red
}

# Check 2: Executable exists
Write-Host "2. Checking executable..." -ForegroundColor Yellow
$exePath = "VisuShield.Core\bin\Release\net8.0-windows\VisuShield.Core.exe"
if (Test-Path $exePath) {
    Write-Host "   ✓ Executable exists" -ForegroundColor Green
} else {
    Write-Host "   ✗ Executable not found" -ForegroundColor Red
}

# Check 3: Application is running
Write-Host "3. Checking if application is running..." -ForegroundColor Yellow
$process = Get-Process VisuShield.Core -ErrorAction SilentlyContinue
if ($process) {
    Write-Host "   ✓ Application is running (PID: $($process.Id))" -ForegroundColor Green
} else {
    Write-Host "   ✗ Application is not running" -ForegroundColor Red
}

# Check 4: Chrome processes
Write-Host "4. Checking Chrome processes..." -ForegroundColor Yellow
$chromeProcesses = Get-Process chrome -ErrorAction SilentlyContinue
if ($chromeProcesses) {
    Write-Host "   ⚠ Chrome is running ($($chromeProcesses.Count) processes)" -ForegroundColor Yellow
    Write-Host "   Chrome needs to be restarted to reload native messaging hosts" -ForegroundColor Yellow
} else {
    Write-Host "   ✓ Chrome is not running" -ForegroundColor Green
}

# Check 5: Test native messaging directly
Write-Host "5. Testing native messaging..." -ForegroundColor Yellow
try {
    $testMessage = '{"type":"ping","timestamp":1234567890}'
    $testMessage | & "VisuShield.Core\bin\Release\net8.0-windows\VisuShield.Core.exe"
    Write-Host "   ✓ Native messaging test completed" -ForegroundColor Green
} catch {
    Write-Host "   ⚠ Native messaging test failed: $($_.Exception.Message)" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "SOLUTION STEPS:" -ForegroundColor Green
Write-Host "===============" -ForegroundColor Green
Write-Host "1. CLOSE ALL CHROME WINDOWS COMPLETELY" -ForegroundColor Red
Write-Host "2. Wait 5 seconds" -ForegroundColor White
Write-Host "3. Reopen Chrome" -ForegroundColor White
Write-Host "4. Go to chrome://extensions/" -ForegroundColor White
Write-Host "5. Find VisuShield extension and click 'Reload'" -ForegroundColor White
Write-Host "6. Test the extension popup" -ForegroundColor White
Write-Host ""
Write-Host "If still not working:" -ForegroundColor Yellow
Write-Host "- Check Chrome extension console (F12 on extension page)" -ForegroundColor White
Write-Host "- Verify extension ID in manifest.json" -ForegroundColor White
Write-Host "- Check if extension has 'nativeMessaging' permission" -ForegroundColor White
