# Simple VisuShield Test
Write-Host "VisuShield Simple Test" -ForegroundColor Green
Write-Host "====================" -ForegroundColor Green

# Check core application
$coreExe = "VisuShield.Core\bin\Debug\net8.0-windows\VisuShield.Core.exe"
if (Test-Path $coreExe) {
    Write-Host "✓ Core application found" -ForegroundColor Green
} else {
    Write-Host "✗ Core application not found" -ForegroundColor Red
}

# Check extension files
$manifest = "VisuShield.Extension\manifest.json"
if (Test-Path $manifest) {
    Write-Host "✓ Extension manifest found" -ForegroundColor Green
} else {
    Write-Host "✗ Extension manifest not found" -ForegroundColor Red
}

# Check native host file
$hostFile = "VisuShield.Extension\host\com.visushield.extension.json"
if (Test-Path $hostFile) {
    Write-Host "✓ Native host file found" -ForegroundColor Green
} else {
    Write-Host "✗ Native host file not found" -ForegroundColor Red
}

Write-Host "Test completed!" -ForegroundColor Cyan