# Simple Display Detection Test
Write-Host "VisuShield Display Detection Test" -ForegroundColor Green
Write-Host "===============================" -ForegroundColor Green
Write-Host ""

# Check screen count using .NET
Add-Type -AssemblyName System.Windows.Forms
$screens = [System.Windows.Forms.Screen]::AllScreens
Write-Host "Total screens detected: $($screens.Length)" -ForegroundColor Cyan

if ($screens.Length -gt 1) {
    Write-Host "✓ Multiple displays detected!" -ForegroundColor Green
    Write-Host "  VisuShield will activate privacy protection" -ForegroundColor Green
    Write-Host ""
    Write-Host "Display Details:" -ForegroundColor Yellow
    for ($i = 0; $i -lt $screens.Length; $i++) {
        $screen = $screens[$i]
        Write-Host "  Display $($i + 1): $($screen.DeviceName)" -ForegroundColor White
        Write-Host "    Bounds: $($screen.Bounds)" -ForegroundColor Gray
        Write-Host "    Primary: $($screen.Primary)" -ForegroundColor Gray
    }
} else {
    Write-Host "✗ Only one display detected" -ForegroundColor Red
    Write-Host "  VisuShield will remain in sleep mode" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Supported Display Modes:" -ForegroundColor Cyan
Write-Host "  • Duplicate/Mirror mode" -ForegroundColor White
Write-Host "  • Extend desktop mode" -ForegroundColor White
Write-Host "  • Second screen only mode" -ForegroundColor White
Write-Host "  • Projector presentation mode" -ForegroundColor White
