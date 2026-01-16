# VisuShield Integration Test Script
# This script tests the complete VisuShield system

param(
    [switch]$Verbose
)

$ErrorActionPreference = "Continue"

Write-Host "VisuShield Integration Test" -ForegroundColor Green
Write-Host "=========================" -ForegroundColor Green
Write-Host ""

# Test 1: Check if core application exists
Write-Host "1. Checking core application..." -ForegroundColor Yellow
$coreExe = "VisuShield.Core\bin\Debug\net8.0-windows\VisuShield.Core.exe"
if (Test-Path $coreExe) {
    Write-Host "   ✓ Core application found" -ForegroundColor Green
} else {
    Write-Host "   ✗ Core application not found. Please build the project first." -ForegroundColor Red
    exit 1
}

# Test 2: Check extension files
Write-Host "2. Checking Chrome extension files..." -ForegroundColor Yellow
$extensionFiles = @(
    "VisuShield.Extension\manifest.json",
    "VisuShield.Extension\background\background.js",
    "VisuShield.Extension\content\content.js",
    "VisuShield.Extension\content\field-detector.js",
    "VisuShield.Extension\popup\popup.html",
    "VisuShield.Extension\popup\popup.js"
)

$allExtensionFilesExist = $true
foreach ($file in $extensionFiles) {
    if (Test-Path $file) {
        Write-Host "   ✓ $file" -ForegroundColor Green
    } else {
        Write-Host "   ✗ $file" -ForegroundColor Red
        $allExtensionFilesExist = $false
    }
}

if (-not $allExtensionFilesExist) {
    Write-Host "   Some extension files are missing!" -ForegroundColor Red
    exit 1
}

# Test 3: Check native messaging host
Write-Host "3. Checking native messaging host..." -ForegroundColor Yellow
$hostFile = "VisuShield.Extension\host\com.visushield.extension.json"
if (Test-Path $hostFile) {
    Write-Host "   ✓ Native messaging host file found" -ForegroundColor Green
    
    # Check if path in host file is correct
    $hostContent = Get-Content $hostFile -Raw | ConvertFrom-Json
    $exePath = $hostContent.path
    
    if (Test-Path $exePath) {
        Write-Host "   ✓ Executable path is valid: $exePath" -ForegroundColor Green
    } else {
        Write-Host "   ⚠ Executable path may be incorrect: $exePath" -ForegroundColor Yellow
        Write-Host "   Please update the path in the host file if needed." -ForegroundColor Yellow
    }
} else {
    Write-Host "   ✗ Native messaging host file not found" -ForegroundColor Red
    exit 1
}

# Test 4: Check Chrome installation
Write-Host "4. Checking Chrome installation..." -ForegroundColor Yellow
$chromePaths = @(
    "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe",
    "$env:PROGRAMFILES\Google\Chrome\Application\chrome.exe",
    "$env:PROGRAMFILES(X86)\Google\Chrome\Application\chrome.exe"
)

$chromeFound = $false
foreach ($path in $chromePaths) {
    if (Test-Path $path) {
        Write-Host "   ✓ Chrome found at: $path" -ForegroundColor Green
        $chromeFound = $true
        break
    }
}

if (-not $chromeFound) {
    Write-Host "   ⚠ Chrome not found in standard locations" -ForegroundColor Yellow
    Write-Host "   Please ensure Chrome is installed" -ForegroundColor Yellow
}

# Test 5: Check .NET 8 runtime
Write-Host "5. Checking .NET 8 runtime..." -ForegroundColor Yellow
try {
    $dotnetVersion = dotnet --version
    if ($dotnetVersion -match "8\.") {
        Write-Host "   ✓ .NET 8 runtime found: $dotnetVersion" -ForegroundColor Green
    } else {
        Write-Host "   ⚠ .NET 8 runtime not found. Current version: $dotnetVersion" -ForegroundColor Yellow
        Write-Host "   Please install .NET 8 runtime" -ForegroundColor Yellow
    }
} catch {
    Write-Host "   ✗ .NET runtime not found" -ForegroundColor Red
    Write-Host "   Please install .NET 8 runtime" -ForegroundColor Red
}

# Test 6: Test native messaging setup
Write-Host "6. Testing native messaging setup..." -ForegroundColor Yellow
$chromeUserData = "$env:LOCALAPPDATA\Google\Chrome\User Data"
$nativeMessagingPath = Join-Path $chromeUserData "NativeMessagingHosts"
$installedHostFile = Join-Path $nativeMessagingPath "com.visushield.extension.json"

if (Test-Path $installedHostFile) {
    Write-Host "   ✓ Native messaging host is installed" -ForegroundColor Green
} else {
    Write-Host "   ⚠ Native messaging host not installed" -ForegroundColor Yellow
    Write-Host "   Run .\setup_native_messaging.ps1 to install" -ForegroundColor Yellow
}

# Test 7: Check log directory
Write-Host "7. Checking log directory..." -ForegroundColor Yellow
$logDir = "$env:LOCALAPPDATA\VisuShield"
if (Test-Path $logDir) {
    Write-Host "   ✓ Log directory exists: $logDir" -ForegroundColor Green
} else {
    Write-Host "   ℹ Log directory will be created on first run" -ForegroundColor Cyan
}

Write-Host ""
Write-Host "Test Summary" -ForegroundColor Green
Write-Host "===========" -ForegroundColor Green

if ($allExtensionFilesExist -and $chromeFound) {
    Write-Host "✓ All basic components are present" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next Steps:" -ForegroundColor Cyan
    Write-Host "1. Run .\setup_native_messaging.ps1 as Administrator" -ForegroundColor White
    Write-Host "2. Build the project: dotnet build" -ForegroundColor White
    Write-Host "3. Load the Chrome extension from VisuShield.Extension folder" -ForegroundColor White
    Write-Host "4. Launch VisuShield.Core.exe" -ForegroundColor White
    Write-Host "5. Test the connection using the extension popup" -ForegroundColor White
} else {
    Write-Host "✗ Some components are missing or incorrect" -ForegroundColor Red
    Write-Host "Please fix the issues above before proceeding" -ForegroundColor Red
}

Write-Host ""
Write-Host "For detailed setup instructions, see README.md" -ForegroundColor Cyan
