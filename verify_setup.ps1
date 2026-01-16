# VisuShield Setup Verification Script
Write-Host "VisuShield Setup Verification" -ForegroundColor Green
Write-Host "=============================" -ForegroundColor Green
Write-Host ""

$allGood = $true

# Check 1: .NET 8 Runtime
Write-Host "1. Checking .NET 8 Runtime..." -ForegroundColor Yellow
try {
    $dotnetVersion = dotnet --version
    if ($dotnetVersion -match "8\.") {
        Write-Host "   ✓ .NET 8 Runtime: $dotnetVersion" -ForegroundColor Green
    } else {
        Write-Host "   ✗ .NET 8 Runtime not found. Current: $dotnetVersion" -ForegroundColor Red
        $allGood = $false
    }
} catch {
    Write-Host "   ✗ .NET Runtime not found" -ForegroundColor Red
    $allGood = $false
}

# Check 2: Chrome Browser
Write-Host "2. Checking Chrome Browser..." -ForegroundColor Yellow
$chromePaths = @(
    "$env:PROGRAMFILES\Google\Chrome\Application\chrome.exe",
    "$env:PROGRAMFILES(X86)\Google\Chrome\Application\chrome.exe"
)

$chromeFound = $false
foreach ($path in $chromePaths) {
    if (Test-Path $path) {
        Write-Host "   ✓ Chrome found: $path" -ForegroundColor Green
        $chromeFound = $true
        break
    }
}

if (-not $chromeFound) {
    Write-Host "   ✗ Chrome not found" -ForegroundColor Red
    $allGood = $false
}

# Check 3: Core Application
Write-Host "3. Checking Core Application..." -ForegroundColor Yellow
$coreExe = "VisuShield.Core\bin\Release\net8.0-windows\VisuShield.Core.exe"
if (Test-Path $coreExe) {
    Write-Host "   ✓ Core application found" -ForegroundColor Green
} else {
    Write-Host "   ✗ Core application not found. Please build first." -ForegroundColor Red
    $allGood = $false
}

# Check 4: Extension Files
Write-Host "4. Checking Extension Files..." -ForegroundColor Yellow
$extensionFiles = @(
    "VisuShield.Extension\manifest.json",
    "VisuShield.Extension\background\background.js",
    "VisuShield.Extension\content\content.js",
    "VisuShield.Extension\popup\popup.html"
)

$extensionGood = $true
foreach ($file in $extensionFiles) {
    if (Test-Path $file) {
        Write-Host "   ✓ $file" -ForegroundColor Green
    } else {
        Write-Host "   ✗ $file" -ForegroundColor Red
        $extensionGood = $false
    }
}

if (-not $extensionGood) {
    $allGood = $false
}

# Check 5: Native Messaging Host
Write-Host "5. Checking Native Messaging Host..." -ForegroundColor Yellow
$hostFile = "VisuShield.Extension\host\com.visushield.extension.json"
if (Test-Path $hostFile) {
    Write-Host "   ✓ Native host file found" -ForegroundColor Green
    
    # Check if path in host file is correct
    try {
        $hostContent = Get-Content $hostFile -Raw | ConvertFrom-Json
        $exePath = $hostContent.path
        
        if (Test-Path $exePath) {
            Write-Host "   ✓ Executable path is valid" -ForegroundColor Green
        } else {
            Write-Host "   ⚠ Executable path may be incorrect: $exePath" -ForegroundColor Yellow
        }
    } catch {
        Write-Host "   ⚠ Could not parse host file" -ForegroundColor Yellow
    }
} else {
    Write-Host "   ✗ Native host file not found" -ForegroundColor Red
    $allGood = $false
}

# Check 6: Installed Native Messaging Host
Write-Host "6. Checking Installed Native Messaging Host..." -ForegroundColor Yellow
$installedHost = "$env:LOCALAPPDATA\Google\Chrome\User Data\NativeMessagingHosts\com.visushield.extension.json"
if (Test-Path $installedHost) {
    Write-Host "   ✓ Native messaging host is installed" -ForegroundColor Green
} else {
    Write-Host "   ⚠ Native messaging host not installed" -ForegroundColor Yellow
    Write-Host "   Run .\setup_native_messaging.ps1 as Administrator" -ForegroundColor Yellow
}

# Check 7: Log Directory
Write-Host "7. Checking Log Directory..." -ForegroundColor Yellow
$logDir = "$env:LOCALAPPDATA\VisuShield"
if (Test-Path $logDir) {
    Write-Host "   ✓ Log directory exists" -ForegroundColor Green
} else {
    Write-Host "   ℹ Log directory will be created on first run" -ForegroundColor Cyan
}

Write-Host ""
Write-Host "Verification Summary" -ForegroundColor Green
Write-Host "===================" -ForegroundColor Green

if ($allGood) {
    Write-Host "✓ All basic components are ready!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next Steps:" -ForegroundColor Cyan
    Write-Host "1. Build the project: dotnet build VisuShield.Core --configuration Release" -ForegroundColor White
    Write-Host "2. Run setup: .\setup_native_messaging.ps1 (as Administrator)" -ForegroundColor White
    Write-Host "3. Load Chrome extension from VisuShield.Extension folder" -ForegroundColor White
    Write-Host "4. Launch: VisuShield.Core\bin\Release\net8.0-windows\VisuShield.Core.exe" -ForegroundColor White
    Write-Host "5. Test connection using extension popup" -ForegroundColor White
} else {
    Write-Host "✗ Some components are missing or incorrect" -ForegroundColor Red
    Write-Host "Please fix the issues above before proceeding" -ForegroundColor Red
}

Write-Host ""
Write-Host "For detailed setup instructions, see COMPLETE_SETUP_GUIDE.md" -ForegroundColor Cyan
