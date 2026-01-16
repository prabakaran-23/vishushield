# 🚀 VisuShield Complete Setup Guide

## ✅ **Prerequisites Verified**
- ✅ .NET 8 Runtime: 8.0.414
- ✅ Chrome Browser: Installed
- ✅ Project Files: Present

---

## 📋 **Step 1: Build the Core Application**

### 1.1 Navigate to Core Project
```bash
cd VisuShield.Core
```

### 1.2 Restore NuGet Packages
```bash
dotnet restore
```

### 1.3 Build the Application
```bash
dotnet build --configuration Release
```

### 1.4 Verify Build Success
```bash
dir bin\Release\net8.0-windows\VisuShield.Core.exe
```

**Expected Output:** ✅ VisuShield.Core.exe should be present

---

## 📋 **Step 2: Set Up Native Messaging**

### 2.1 Run Setup Script as Administrator
```powershell
# Open PowerShell as Administrator
# Navigate to project directory
cd C:\Users\Asus\visushieldcursor

# Run the setup script
.\setup_native_messaging.ps1
```

### 2.2 Verify Native Messaging Installation
```powershell
# Check if host file was installed
dir "$env:LOCALAPPDATA\Google\Chrome\User Data\NativeMessagingHosts\com.visushield.extension.json"
```

**Expected Output:** ✅ File should exist with correct path

---

## 📋 **Step 3: Load Chrome Extension**

### 3.1 Open Chrome Extensions Page
1. Open Chrome browser
2. Go to `chrome://extensions/`
3. Enable **"Developer mode"** (toggle in top-right)

### 3.2 Load the Extension
1. Click **"Load unpacked"**
2. Navigate to: `C:\Users\Asus\visushieldcursor\VisuShield.Extension`
3. Click **"Select Folder"**

### 3.3 Verify Extension Installation
- ✅ Extension should appear in the list
- ✅ Status should show "Enabled"
- ✅ No error messages should be visible

---

## 📋 **Step 4: Launch VisuShield Application**

### 4.1 Run the Core Application
```bash
# Navigate to build output
cd VisuShield.Core\bin\Release\net8.0-windows

# Launch the application
.\VisuShield.Core.exe
```

### 4.2 Verify Application Started
- ✅ System tray icon should appear
- ✅ No error dialogs should show
- ✅ Application should run silently in background

---

## 📋 **Step 5: Test Chrome Extension Connection**

### 5.1 Open Extension Popup
1. Click the VisuShield extension icon in Chrome toolbar
2. Check the popup window

### 5.2 Verify Connection Status
**Expected Status:**
- ✅ Status: "Connected"
- ✅ Native: "Connected"
- ✅ Fields: "0" (initially)

### 5.3 Test Field Detection
1. Go to any website with login form (e.g., Gmail, Facebook)
2. Click on password field
3. Check if extension detects the field

---

## 📋 **Step 6: Test Projector Detection**

### 6.1 Connect External Display
- Connect projector, external monitor, or use Windows + P to extend/duplicate

### 6.2 Verify Detection
1. Check system tray icon
2. Look for notification (if enabled)
3. Check logs for detection messages

### 6.3 Test Blur Functionality
1. Open any application with sensitive fields
2. Verify fields are blurred when projector is connected
3. Test with both web and native applications

---

## 📋 **Step 7: Comprehensive Testing**

### 7.1 Test All Display Modes
```powershell
# Test different display configurations
# Press Windows + P and cycle through:
# - PC screen only
# - Duplicate
# - Extend
# - Second screen only
```

### 7.2 Test Field Detection
**Web Applications:**
- Gmail login
- Facebook login
- Banking websites
- Any site with password fields

**Native Applications:**
- Windows login screen
- Application login dialogs
- Password managers
- Any Windows app with sensitive fields

### 7.3 Test Blur Effects
- Verify blur intensity is appropriate
- Check that password fields get stronger blur
- Ensure usernames get moderate blur
- Test real-time updates

---

## 📋 **Step 8: Verify Logging and Debugging**

### 8.1 Check Log Files
```powershell
# View log file
Get-Content "$env:LOCALAPPDATA\VisuShield\visushield.log" -Tail 20
```

### 8.2 Check Extension Console
1. Go to `chrome://extensions/`
2. Click "Details" on VisuShield extension
3. Click "Inspect views: background page"
4. Check console for any errors

### 8.3 Check Native Messaging
```powershell
# Test native messaging directly
echo '{"type":"ping","timestamp":1234567890}' | "VisuShield.Core\bin\Release\net8.0-windows\VisuShield.Core.exe"
```

---

## 📋 **Step 9: Performance and Stability Testing**

### 9.1 Long-Running Test
- Leave application running for 30+ minutes
- Check for memory leaks
- Verify connection stability

### 9.2 Multiple Display Test
- Connect/disconnect external display multiple times
- Verify detection works consistently
- Check for any crashes or errors

### 9.3 Extension Communication Test
- Open/close multiple Chrome tabs
- Navigate between different websites
- Verify field detection works across sites

---

## 📋 **Step 10: Final Verification Checklist**

### ✅ **Core Application**
- [ ] Application starts without errors
- [ ] System tray icon appears
- [ ] No error dialogs shown
- [ ] Logs are being written

### ✅ **Chrome Extension**
- [ ] Extension loads successfully
- [ ] Popup shows "Connected" status
- [ ] No console errors
- [ ] Field detection works

### ✅ **Native Messaging**
- [ ] Extension connects to native app
- [ ] Messages are exchanged successfully
- [ ] Connection remains stable
- [ ] No disconnection errors

### ✅ **Display Detection**
- [ ] Detects external display connection
- [ ] Activates protection automatically
- [ ] Deactivates when display disconnected
- [ ] Works in all display modes

### ✅ **Blur Functionality**
- [ ] Sensitive fields are detected
- [ ] Blur effect is applied correctly
- [ ] Different field types get appropriate blur
- [ ] Real-time updates work

### ✅ **Settings and Configuration**
- [ ] System tray menu works
- [ ] Settings can be changed
- [ ] Notifications work (if enabled)
- [ ] Auto-start works (if enabled)

---

## 🚨 **Troubleshooting Common Issues**

### Issue: Extension shows "Disconnected"
**Solution:**
1. Check if VisuShield.Core.exe is running
2. Verify native messaging host is installed
3. Check executable path in host file
4. Restart both Chrome and VisuShield

### Issue: No blur effect visible
**Solution:**
1. Verify external display is connected
2. Check if "Projector Mode Only" is enabled
3. Ensure protection is enabled in settings
4. Check for error messages in logs

### Issue: Application crashes on startup
**Solution:**
1. Check .NET 8 runtime is installed
2. Verify all dependencies are present
3. Check Windows Event Viewer for errors
4. Run as Administrator if needed

### Issue: Field detection not working
**Solution:**
1. Check Chrome extension permissions
2. Verify content scripts are loaded
3. Test on different websites
4. Check extension console for errors

---

## 📞 **Support and Debugging**

### Log Locations
- **Application Logs:** `%LOCALAPPDATA%\VisuShield\visushield.log`
- **Chrome Extension:** Chrome DevTools console
- **Windows Events:** Event Viewer → Windows Logs → Application

### Debug Commands
```powershell
# Check if application is running
Get-Process VisuShield.Core -ErrorAction SilentlyContinue

# Check native messaging host
dir "$env:LOCALAPPDATA\Google\Chrome\User Data\NativeMessagingHosts\"

# Test display detection
Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.Screen]::AllScreens
```

### Performance Monitoring
- Monitor CPU usage during blur processing
- Check memory usage over time
- Verify no memory leaks
- Test with multiple displays

---

## 🎯 **Success Criteria**

**VisuShield is working correctly when:**
1. ✅ Application starts without errors
2. ✅ Chrome extension connects successfully
3. ✅ External display detection works
4. ✅ Sensitive fields are detected and blurred
5. ✅ All display modes are supported
6. ✅ Settings and configuration work
7. ✅ Logging and debugging are functional
8. ✅ Performance is stable over time

**Congratulations! 🎉 VisuShield is now fully operational and protecting your privacy during screen sharing sessions.**
