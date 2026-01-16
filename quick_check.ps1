# Quick VisuShield Check
Write-Host "VisuShield Quick Check" -ForegroundColor Green
Write-Host "=====================" -ForegroundColor Green

# Check .NET
Write-Host "1. .NET Runtime:" -ForegroundColor Yellow
try {
    $version = dotnet --version
    Write-Host "   $version" -ForegroundColor Green
} catch {
    Write-Host "   Not found" -ForegroundColor Red
}

# Check Chrome
Write-Host "2. Chrome Browser:" -ForegroundColor Yellow
if (Test-Path "$env:PROGRAMFILES\Google\Chrome\Application\chrome.exe") {
    Write-Host "   Found" -ForegroundColor Green
} else {
    Write-Host "   Not found" -ForegroundColor Red
}

# Check Core App
Write-Host "3. Core Application:" -ForegroundColor Yellow
if (Test-Path "VisuShield.Core\bin\Release\net8.0-windows\VisuShield.Core.exe") {
    Write-Host "   Found" -ForegroundColor Green
} else {
    Write-Host "   Not found - Need to build" -ForegroundColor Yellow
}

# Check Extension
Write-Host "4. Extension Files:" -ForegroundColor Yellow
if (Test-Path "VisuShield.Extension\manifest.json") {
    Write-Host "   Found" -ForegroundColor Green
} else {
    Write-Host "   Not found" -ForegroundColor Red
}

Write-Host ""
Write-Host "Ready to proceed with setup!" -ForegroundColor Cyan
