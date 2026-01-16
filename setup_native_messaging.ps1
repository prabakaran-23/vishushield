# VisuShield Native Messaging Setup Script
# This script helps set up the native messaging host for Chrome extensions

param(
    [string]$ChromeUserDataPath = "",
    [switch]$Uninstall
)

$ErrorActionPreference = "Stop"

# Function to get Chrome user data path
function Get-ChromeUserDataPath {
    $possiblePaths = @(
        "$env:LOCALAPPDATA\Google\Chrome\User Data",
        "$env:APPDATA\Google\Chrome\User Data",
        "$env:USERPROFILE\AppData\Local\Google\Chrome\User Data"
    )
    
    foreach ($path in $possiblePaths) {
        if (Test-Path $path) {
            return $path
        }
    }
    
    throw "Chrome user data directory not found. Please specify the path manually."
}

# Function to install native messaging host
function Install-NativeMessagingHost {
    param($ChromeUserDataPath)
    
    $nativeMessagingPath = Join-Path $ChromeUserDataPath "NativeMessagingHosts"
    
    if (-not (Test-Path $nativeMessagingPath)) {
        Write-Host "Creating NativeMessagingHosts directory..."
        New-Item -ItemType Directory -Path $nativeMessagingPath -Force | Out-Null
    }
    
    $hostFile = Join-Path $nativeMessagingPath "com.visushield.extension.json"
    $sourceFile = "VisuShield.Extension\host\com.visushield.extension.json"
    
    if (Test-Path $sourceFile) {
        Write-Host "Installing native messaging host..."
        Copy-Item $sourceFile $hostFile -Force
        Write-Host "Native messaging host installed successfully!"
        Write-Host "Host file location: $hostFile"
    } else {
        Write-Error "Source host file not found: $sourceFile"
    }
}

# Function to uninstall native messaging host
function Uninstall-NativeMessagingHost {
    param($ChromeUserDataPath)
    
    $nativeMessagingPath = Join-Path $ChromeUserDataPath "NativeMessagingHosts"
    $hostFile = Join-Path $nativeMessagingPath "com.visushield.extension.json"
    
    if (Test-Path $hostFile) {
        Write-Host "Removing native messaging host..."
        Remove-Item $hostFile -Force
        Write-Host "Native messaging host removed successfully!"
    } else {
        Write-Host "Native messaging host not found."
    }
}

# Main execution
try {
    if ($ChromeUserDataPath -eq "") {
        $ChromeUserDataPath = Get-ChromeUserDataPath
    }
    
    Write-Host "Chrome User Data Path: $ChromeUserDataPath"
    
    if ($Uninstall) {
        Uninstall-NativeMessagingHost -ChromeUserDataPath $ChromeUserDataPath
    } else {
        Install-NativeMessagingHost -ChromeUserDataPath $ChromeUserDataPath
        
        Write-Host ""
        Write-Host "Setup complete! Next steps:"
        Write-Host "1. Build the VisuShield.Core project"
        Write-Host "2. Load the Chrome extension from VisuShield.Extension folder"
        Write-Host "3. Test the connection using the extension popup"
        Write-Host ""
        Write-Host "Logs will be available at: $env:LOCALAPPDATA\VisuShield\visushield.log"
    }
} catch {
    Write-Error "Setup failed: $($_.Exception.Message)"
    exit 1
}
