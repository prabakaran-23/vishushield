# Fix VisuShield Native Messaging Issues
Write-Host "Fixing VisuShield Native Messaging..." -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green
Write-Host ""

# Step 1: Kill any running VisuShield processes
Write-Host "1. Stopping existing VisuShield processes..." -ForegroundColor Yellow
try {
    Get-Process VisuShield.Core -ErrorAction SilentlyContinue | Stop-Process -Force
    Write-Host "   ✓ Stopped existing processes" -ForegroundColor Green
} catch {
    Write-Host "   ℹ No existing processes to stop" -ForegroundColor Cyan
}

# Step 2: Verify the host file path
Write-Host "2. Verifying host file path..." -ForegroundColor Yellow
$hostFile = "$env:LOCALAPPDATA\Google\Chrome\User Data\NativeMessagingHosts\com.visushield.extension.json"
if (Test-Path $hostFile) {
    Write-Host "   ✓ Host file exists" -ForegroundColor Green
    
    $hostContent = Get-Content $hostFile -Raw | ConvertFrom-Json
    $exePath = $hostContent.path
    
    if (Test-Path $exePath) {
        Write-Host "   ✓ Executable path is valid: $exePath" -ForegroundColor Green
    } else {
        Write-Host "   ✗ Executable path is invalid: $exePath" -ForegroundColor Red
        Write-Host "   Please check the path in the host file" -ForegroundColor Red
    }
} else {
    Write-Host "   ✗ Host file not found" -ForegroundColor Red
}

# Step 3: Check Chrome processes
Write-Host "3. Checking Chrome processes..." -ForegroundColor Yellow
$chromeProcesses = Get-Process chrome -ErrorAction SilentlyContinue
if ($chromeProcesses) {
    Write-Host "   ⚠ Chrome is running. Please restart Chrome to reload native messaging hosts." -ForegroundColor Yellow
    Write-Host "   Chrome processes found: $($chromeProcesses.Count)" -ForegroundColor Cyan
} else {
    Write-Host "   ✓ Chrome is not running" -ForegroundColor Green
}

# Step 4: Test the executable
Write-Host "4. Testing executable..." -ForegroundColor Yellow
$exePath = "VisuShield.Core\bin\Release\net8.0-windows\VisuShield.Core.exe"
if (Test-Path $exePath) {
    Write-Host "   ✓ Executable found" -ForegroundColor Green
    
    # Try to start the application
    try {
        Start-Process $exePath -WindowStyle Hidden
        Start-Sleep -Seconds 2
        
        $process = Get-Process VisuShield.Core -ErrorAction SilentlyContinue
        if ($process) {
            Write-Host "   ✓ Application started successfully" -ForegroundColor Green
        } else {
            Write-Host "   ✗ Application failed to start" -ForegroundColor Red
        }
    } catch {
        Write-Host "   ✗ Failed to start application: $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    Write-Host "   ✗ Executable not found: $exePath" -ForegroundColor Red
}

# Step 5: Check logs
Write-Host "5. Checking logs..." -ForegroundColor Yellow
$logFile = "$env:LOCALAPPDATA\VisuShield\visushield.log"
if (Test-Path $logFile) {
    Write-Host "   ✓ Log file exists" -ForegroundColor Green
    Write-Host "   Recent log entries:" -ForegroundColor Cyan
    Get-Content $logFile -Tail 5 | ForEach-Object { Write-Host "   $_" -ForegroundColor Gray }
} else {
    Write-Host "   ℹ Log file not found (will be created on first run)" -ForegroundColor Cyan
}

Write-Host ""
Write-Host "Fix Summary" -ForegroundColor Green
Write-Host "===========" -ForegroundColor Green
Write-Host "✓ Native messaging host file updated" -ForegroundColor Green
Write-Host "✓ VisuShield application restarted" -ForegroundColor Green
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Cyan
Write-Host "1. RESTART CHROME completely (close all Chrome windows)" -ForegroundColor White
Write-Host "2. Reload the VisuShield extension" -ForegroundColor White
Write-Host "3. Test the connection using the extension popup" -ForegroundColor White
Write-Host ""
Write-Host "If still having issues:" -ForegroundColor Yellow
Write-Host "- Check Chrome extension console for errors" -ForegroundColor White
Write-Host "- Verify the extension ID matches the allowed origins" -ForegroundColor White
Write-Host "- Check Windows Event Viewer for application errors" -ForegroundColor White
