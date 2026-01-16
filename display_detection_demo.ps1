# VisuShield Display Detection Demo
# This script demonstrates how VisuShield detects projectors in different modes

Write-Host "VisuShield Display Detection Demo" -ForegroundColor Green
Write-Host "=================================" -ForegroundColor Green
Write-Host ""

# Method 1: Screen Count Detection
Write-Host "Method 1: Screen Count Detection" -ForegroundColor Yellow
$screens = [System.Windows.Forms.Screen]::AllScreens
Write-Host "Total screens detected: $($screens.Length)" -ForegroundColor Cyan

if ($screens.Length -gt 1) {
    Write-Host "✓ Multiple displays detected - Projector/External display present" -ForegroundColor Green
    
    foreach ($screen in $screens) {
        Write-Host "  - Display: $($screen.DeviceName)" -ForegroundColor White
        Write-Host "    Bounds: $($screen.Bounds)" -ForegroundColor Gray
        Write-Host "    Primary: $($screen.Primary)" -ForegroundColor Gray
    }
} else {
    Write-Host "✗ Only one display detected - No projector/external display" -ForegroundColor Red
}

Write-Host ""

# Method 2: Display Device Enumeration (simplified)
Write-Host "Method 2: Display Device Analysis" -ForegroundColor Yellow
try {
    Add-Type -TypeDefinition @"
        using System;
        using System.Runtime.InteropServices;
        
        public class DisplayInfo {
            [DllImport("user32.dll")]
            public static extern int GetSystemMetrics(int nIndex);
            
            public static int GetDisplayCount() {
                return GetSystemMetrics(80); // SM_CMONITORS
            }
        }
"@
    
    $displayCount = [DisplayInfo]::GetDisplayCount()
    Write-Host "System reports $displayCount display(s)" -ForegroundColor Cyan
    
    if ($displayCount -gt 1) {
        Write-Host "✓ System confirms multiple displays" -ForegroundColor Green
    } else {
        Write-Host "✗ System reports single display only" -ForegroundColor Red
    }
} catch {
    Write-Host "⚠ Could not query system display count" -ForegroundColor Yellow
}

Write-Host ""

# Method 3: WMI Video Controller Check
Write-Host "Method 3: WMI Video Controller Analysis" -ForegroundColor Yellow
try {
    $videoControllers = Get-WmiObject -Class Win32_VideoController | Where-Object { $_.Availability -eq 3 }
    Write-Host "Active video controllers: $($videoControllers.Count)" -ForegroundColor Cyan
    
    foreach ($controller in $videoControllers) {
        Write-Host "  - $($controller.Name)" -ForegroundColor White
        Write-Host "    Status: $($controller.Status)" -ForegroundColor Gray
    }
    
    if ($videoControllers.Count -gt 1) {
        Write-Host "✓ Multiple active video controllers detected" -ForegroundColor Green
    } else {
        Write-Host "ℹ Single video controller (may still support multiple displays)" -ForegroundColor Cyan
    }
} catch {
    Write-Host "⚠ Could not query WMI video controllers" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Detection Summary" -ForegroundColor Green
Write-Host "================" -ForegroundColor Green

if ($screens.Length -gt 1) {
    Write-Host "✓ PROJECTOR/EXTERNAL DISPLAY DETECTED" -ForegroundColor Green
    Write-Host "  VisuShield will activate privacy protection" -ForegroundColor Green
} else {
    Write-Host "✗ No external display detected" -ForegroundColor Red
    Write-Host "  VisuShield will remain in sleep mode" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Supported Display Modes:" -ForegroundColor Cyan
Write-Host "  • Duplicate/Mirror mode" -ForegroundColor White
Write-Host "  • Extend desktop mode" -ForegroundColor White
Write-Host "  • Second screen only mode" -ForegroundColor White
Write-Host "  • Projector presentation mode" -ForegroundColor White
Write-Host "  • External monitor mode" -ForegroundColor White
