using System;
using System.Windows;
using VisuShield.Services;

namespace VisuShield
{
    /// <summary>
    /// Main application entry point for VisuShield
    /// </summary>
    public partial class App : Application
    {
        private static System.Threading.Mutex _mutex;
        private WPFTrayManager _trayManager;
        private ProjectorBlurService _blurService;
        private WindowTracker _windowTracker;
        private DisplayManager _displayManager;
        private HotkeyManager _hotkeyManager;
        private MessageHookService _messageHook;

        protected override void OnStartup(StartupEventArgs e)
        {
            // Ensure only one instance is running
            _mutex = new System.Threading.Mutex(true, "VisuShieldApp", out bool createdNew);
            if (!createdNew)
            {
                // Try to bring existing instance to foreground
                BringExistingInstanceToForeground();
                Shutdown();
                return;
            }

            try
            {
                // Initialize services
                _displayManager = new DisplayManager();
                _blurService = new ProjectorBlurService();
                _windowTracker = new WindowTracker();
                _hotkeyManager = new HotkeyManager();
                _messageHook = new MessageHookService(_hotkeyManager);
                _trayManager = new WPFTrayManager(_blurService, _windowTracker, _displayManager, _hotkeyManager);

                // Initialize tray manager (this will show the system tray icon)
                _trayManager.Initialize();

                // Set up hotkey for Ctrl+Shift+B
                _hotkeyManager.RegisterHotkey(System.Windows.Forms.Keys.B, 
                    System.Windows.Forms.Keys.Control | System.Windows.Forms.Keys.Shift, 
                    () => _blurService.ToggleBlur());

                // Install message hook for hotkey handling
                var mainWindow = new MainWindow();
                _messageHook.InstallHook(mainWindow);

                // Start window tracking
                _windowTracker.StartTracking();

                // Don't show main window - we only use system tray
                ShutdownMode = ShutdownMode.OnExplicitShutdown;

                base.OnStartup(e);
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Failed to start VisuShield: {ex.Message}", "VisuShield Error", 
                    MessageBoxButton.OK, MessageBoxImage.Error);
                Shutdown();
            }
        }

        protected override void OnExit(ExitEventArgs e)
        {
            try
            {
                _messageHook?.UninstallHook();
                _hotkeyManager?.Dispose();
                _windowTracker?.Dispose();
                _displayManager?.Dispose();
                _blurService?.Dispose();
                _trayManager?.Dispose();
                _mutex?.ReleaseMutex();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error during shutdown: {ex.Message}");
            }

            base.OnExit(e);
        }


        private void BringExistingInstanceToForeground()
        {
            try
            {
                var currentProcess = System.Diagnostics.Process.GetCurrentProcess();
                var processes = System.Diagnostics.Process.GetProcessesByName("VisuShield");
                
                foreach (var process in processes)
                {
                    if (process.Id != currentProcess.Id && !process.HasExited)
                    {
                        // Try to bring the window to foreground
                        SetForegroundWindow(process.MainWindowHandle);
                        break;
                    }
                }
            }
            catch
            {
                // Ignore errors when trying to bring existing instance to foreground
            }
        }

        [System.Runtime.InteropServices.DllImport("user32.dll")]
        private static extern bool SetForegroundWindow(IntPtr hWnd);
    }
}
