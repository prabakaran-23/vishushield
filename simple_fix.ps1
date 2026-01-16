# Simple VisuShield Fix
Write-Host "Fixing VisuShield Native Messaging..." -ForegroundColor Green

# Stop existing processes
Write-Host "Stopping existing processes..." -ForegroundColor Yellow
Get-Process VisuShield.Core -ErrorAction SilentlyContinue | Stop-Process -Force

# Check host file
Write-Host "Checking host file..." -ForegroundColor Yellow
$hostFile = "$env:LOCALAPPDATA\Google\Chrome\User Data\NativeMessagingHosts\com.visushield.extension.json"
if (Test-Path $hostFile) {
    Write-Host "Host file exists" -ForegroundColor Green
    $content = Get-Content $hostFile -Raw | ConvertFrom-Json
    Write-Host "Path: $($content.path)" -ForegroundColor Cyan
} else {
    Write-Host "Host file not found" -ForegroundColor Red
}

# Start application
Write-Host "Starting VisuShield..." -ForegroundColor Yellow
Start-Process "VisuShield.Core\bin\Release\net8.0-windows\VisuShield.Core.exe" -WindowStyle Hidden

Write-Host ""
Write-Host "IMPORTANT: RESTART CHROME COMPLETELY!" -ForegroundColor Red
Write-Host "1. Close ALL Chrome windows" -ForegroundColor White
Write-Host "2. Reopen Chrome" -ForegroundColor White
Write-Host "3. Test the extension popup" -ForegroundColor White
