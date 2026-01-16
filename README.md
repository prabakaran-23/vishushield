# VisuShield v2.0 - Projector Privacy Protection Tool

## 🛡️ Overview

VisuShield is a **dual-display privacy protection tool** designed specifically for presenters, teachers, and students who connect their laptop to a projector. It provides intelligent privacy protection by:

- **👨‍💻 Keeping your main laptop screen completely normal** (so you can see everything)
- **📽️ Blurring only the projector output** (so the audience sees only what you want)
- **🎯 Automatically detecting and protecting the projector display**
- **⚡ Smart app-based visibility control** (only selected apps appear on projector)

## ✨ Key Features

### 🎯 **Dual-Display Intelligence**
- **Automatic Projector Detection**: Identifies projector/secondary display automatically
- **Main Screen Protection**: Your laptop screen remains completely normal and visible
- **Projector-Only Blurring**: Blur overlay appears only on the projector output
- **Smart Display Management**: Handles projector connection/disconnection dynamically

### 🛡️ **Privacy Protection**
- **App-Based Visibility**: Only selected applications appear clearly on projector
- **Real-time Window Tracking**: Monitors active windows every 200ms
- **Intelligent Blurring**: Everything else on projector is blurred for privacy
- **Global Hotkey Support**: Press `Ctrl+Shift+B` to toggle blur instantly

### ⚡ **Performance & Usability**
- **Lightweight Operation**: Minimal CPU and memory usage
- **Smooth Performance**: Optimized blur effects with no flickering
- **System Tray Integration**: Runs quietly in background
- **Easy Configuration**: Intuitive control panel for setup

## 🚀 Quick Start

### Prerequisites

- Windows 10/11
- .NET 8.0 Runtime (included with Windows 11, download for Windows 10)

### Installation

1. **Clone or download** the VisuShield source code
2. **Open Command Prompt** or PowerShell in the project directory
3. **Build the application**:
   ```bash
   dotnet build
   ```
4. **Run the application**:
```bash
   dotnet run
   ```

### First Run

1. **Look for the VisuShield projector icon** in your system tray (bottom-right corner)
2. **Connect your projector** - VisuShield will automatically detect it
3. **Right-click the tray icon** and select "Configure Protected App..."
4. **Enter the application name** you want to show on projector (e.g., "PowerPoint", "Chrome", "Teams")
5. **Click Apply** to save your settings
6. **Enable blur protection** from the tray menu or press `Ctrl+Shift+B`

## 🎯 How to Use

### Basic Usage

1. **Connect Projector**:
   - Connect your laptop to the projector/external display
   - VisuShield automatically detects the projector
   - You'll see a notification confirming projector detection

2. **Configure Protected App**:
   - Right-click the VisuShield tray icon
   - Select "Configure Protected App..."
   - Type the name of the application you want to show on projector
   - Click "Apply"

3. **Enable Projector Blur**:
   - Right-click the tray icon
   - Select "Enable Projector Blur"
   - OR press `Ctrl+Shift+B`

4. **Present with Privacy**:
   - **Your laptop screen**: Shows everything normally (for you)
   - **Projector output**: Shows only your selected app, everything else blurred
   - Switch to your protected app → projector shows it clearly
   - Switch to other apps → projector blurs automatically

### Global Hotkeys

- **`Ctrl+Shift+B`**: Toggle blur mode on/off
- **`Escape`** (in control panel): Close the control panel

### System Tray Menu

- **Configure Protected App...**: Open the projector control panel
- **Enable/Disable Projector Blur**: Toggle blur functionality
- **Show Control Panel**: Open the floating control panel
- **Display Information**: Show connected displays and projector status
- **About VisuShield**: Show application information
- **Exit**: Close the application

## 🔧 Configuration

### Supported Application Names

You can enter any of the following formats:
- **Process Name**: `PowerPoint`, `chrome`, `notepad`, `excel`
- **Partial Window Title**: `PowerPoint`, `Google Chrome`, `Notepad`
- **Case Insensitive**: `powerpoint`, `CHROME`, `Notepad` all work

### Examples

| Application | Enter This | Use Case |
|-------------|------------|----------|
| Microsoft PowerPoint | `PowerPoint` or `powerpoint` | Presentations |
| Google Chrome | `chrome` or `Chrome` | Web demos |
| Microsoft Teams | `teams` or `Teams` | Video meetings |
| Zoom | `zoom` or `Zoom` | Video conferences |
| Adobe Acrobat | `acrobat` or `Acrobat` | PDF presentations |
| Microsoft Word | `winword` or `Word` | Document editing |
| Notepad | `notepad` or `Notepad` | Simple text display |

### Projector Detection

VisuShield automatically identifies projectors in both display modes:

**Extend Mode:**
- **Different resolution** than your main screen
- **Different position** (usually to the right of main screen)
- **External display connection** detected by Windows

**Duplicate Mode:**
- **Same resolution** as your main screen
- **Same position** as your main screen
- **Different device name** (non-primary display)
- **External display connection** detected by Windows

**Supported Display Modes:**
- ✅ **Extend Mode** (Win+P → Extend) - Full projector detection
- ✅ **Duplicate Mode** (Win+P → Duplicate) - Full projector detection
- ❌ **Second Screen Only** (Win+P → Second screen only) - Not supported

## 🏗️ Architecture

### Core Components

- **`App.xaml.cs`**: Main application entry point and service coordination
- **`ProjectorTrayManager.cs`**: System tray icon and projector-specific controls
- **`ProjectorControlPanel.xaml`**: Projector configuration window
- **`DisplayManager.cs`**: Multi-display detection and projector identification
- **`ProjectorBlurService.cs`**: Projector-specific blur overlay management
- **`ProjectorBlurWindow.xaml`**: Projector-only blur overlay window
- **`WindowTracker.cs`**: Real-time window monitoring and app detection
- **`HotkeyManager.cs`**: Global hotkey registration and handling
- **`MessageHookService.cs`**: Windows message processing

### Key Features

- **Dual-Display Architecture**: Separate handling for main screen and projector
- **Automatic Projector Detection**: Smart identification of secondary displays
- **Projector-Only Blurring**: Blur overlay appears only on projector output
- **Real-time App Tracking**: Monitors active applications every 200ms
- **Thread-Safe Operations**: All services are thread-safe with proper locking
- **Memory Efficient**: Minimal memory footprint with proper disposal
- **Comprehensive Error Handling**: Robust error handling and logging

## 🛠️ Development

### Building from Source

```bash
# Clone the repository
git clone <repository-url>
cd VisuShield

# Restore dependencies
dotnet restore

# Build the application
dotnet build

# Run the application
dotnet run

# Build for release
dotnet build -c Release
```

### Project Structure

```
VisuShield/
├── App.xaml                    # Application resources and styles
├── App.xaml.cs                 # Main application entry point
├── MainWindow.xaml             # Hidden main window (for message handling)
├── MainWindow.xaml.cs          # Main window code-behind
├── ProjectorControlPanel.xaml  # Projector configuration UI
├── ProjectorControlPanel.xaml.cs # Projector control logic
├── ProjectorBlurWindow.xaml    # Projector-only blur overlay UI
├── ProjectorBlurWindow.xaml.cs # Projector blur overlay logic
├── Services/
│   ├── ProjectorTrayManager.cs # System tray with projector controls
│   ├── DisplayManager.cs       # Multi-display detection
│   ├── ProjectorBlurService.cs # Projector-specific blur management
│   ├── WindowTracker.cs        # Real-time window monitoring
│   ├── HotkeyManager.cs        # Global hotkey handling
│   └── MessageHookService.cs   # Windows message processing
├── Models/
│   └── WindowInfo.cs           # Window information model
├── VisuShield.csproj           # Project file
└── README.md                   # This file
```

## 🐛 Troubleshooting

### Common Issues

**Q: Projector not detected**
- A: Ensure projector is connected and recognized by Windows
- A: Check Windows display settings (Win+P) to confirm projector is active
- A: Try disconnecting and reconnecting the projector cable
- A: Restart VisuShield after connecting projector

**Q: Blur appears on main screen instead of projector**
- A: This is the old behavior - the new version only blurs the projector
- A: Ensure you're running the latest version of VisuShield
- A: Check that projector is properly detected in Display Information

**Q: Hotkey doesn't work**
- A: Make sure no other application is using `Ctrl+Shift+B`
- A: Try running as administrator if needed
- A: Check if VisuShield is running (look for tray icon)

**Q: Application name not recognized**
- A: Use the process name (e.g., `chrome` instead of `Google Chrome`)
- A: Check the exact window title in Task Manager
- A: Try partial names (e.g., `powerpoint` instead of `Microsoft PowerPoint`)

**Q: Blur doesn't appear on projector**
- A: Enable projector blur from the tray menu
- A: Check if projector is detected (right-click tray → Display Information)
- A: Ensure the protected app name is correct

### Performance Tips

- **Close unnecessary applications** for better performance
- **Use specific process names** instead of partial window titles
- **Disable projector blur** when not presenting to save resources
- **Ensure stable projector connection** to avoid display detection issues

## 📝 License

Copyright © 2024 VisuShield. All rights reserved.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📞 Support

For issues, questions, or feature requests, please create an issue in the repository.

---

## 🎯 **Example Use Case**

**Scenario**: You're giving a PowerPoint presentation with a projector connected.

1. **Connect projector** → VisuShield detects it automatically
2. **Configure "PowerPoint"** as the protected app
3. **Enable projector blur** → Only PowerPoint shows on projector
4. **Your laptop screen** → Shows everything normally (notifications, desktop, etc.)
5. **Projector output** → Shows only PowerPoint, everything else blurred
6. **Switch to Chrome** → Projector blurs, your laptop shows Chrome normally
7. **Switch back to PowerPoint** → Projector shows PowerPoint clearly again
8. **Press Ctrl+Shift+B** → Temporarily disable blur for demonstrations

**Result**: Your audience only sees your presentation, while you maintain full control and privacy on your laptop screen.

---

**VisuShield v2.0** - Smart dual-display privacy protection for presenters! 🛡️📽️