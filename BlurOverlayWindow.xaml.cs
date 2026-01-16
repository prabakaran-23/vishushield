using System;
using System.Windows;
using System.Windows.Interop;
using System.Runtime.InteropServices;

namespace VisuShield
{
    /// <summary>
    /// Full-screen blur overlay window that covers all screens
    /// </summary>
    public partial class BlurOverlayWindow : Window
    {
        // Windows API constants
        private const int WS_EX_TRANSPARENT = 0x00000020;
        private const int WS_EX_LAYERED = 0x00080000;
        private const int GWL_EXSTYLE = -20;

        // Windows API imports
        [DllImport("user32.dll")]
        private static extern int SetWindowLong(IntPtr hWnd, int nIndex, int dwNewLong);

        [DllImport("user32.dll")]
        private static extern int GetWindowLong(IntPtr hWnd, int nIndex);

        [DllImport("user32.dll")]
        private static extern bool SetLayeredWindowAttributes(IntPtr hwnd, uint crKey, byte bAlpha, uint dwFlags);

        public BlurOverlayWindow()
        {
            InitializeComponent();
            SetupWindow();
        }

        private void SetupWindow()
        {
            try
            {
                // Set window to cover only the primary screen (not projector)
                var primaryScreen = System.Windows.Forms.Screen.PrimaryScreen;
                var workingArea = primaryScreen.WorkingArea;
                
                this.Left = workingArea.Left;
                this.Top = workingArea.Top;
                this.Width = workingArea.Width;
                this.Height = workingArea.Height;

                // Make window click-through
                this.Loaded += OnWindowLoaded;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error setting up overlay window: {ex.Message}");
            }
        }

        private void OnWindowLoaded(object sender, RoutedEventArgs e)
        {
            try
            {
                // Get window handle
                var helper = new WindowInteropHelper(this);
                var hwnd = helper.Handle;

                // Make window click-through
                var exStyle = GetWindowLong(hwnd, GWL_EXSTYLE);
                SetWindowLong(hwnd, GWL_EXSTYLE, exStyle | WS_EX_TRANSPARENT | WS_EX_LAYERED);

                // Set window to be always on top and transparent
                SetLayeredWindowAttributes(hwnd, 0, 200, 0x00000002); // LWA_ALPHA
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error configuring overlay window: {ex.Message}");
            }
        }

        protected override void OnSourceInitialized(EventArgs e)
        {
            base.OnSourceInitialized(e);
            
            try
            {
                // Ensure window covers all screens
                var helper = new WindowInteropHelper(this);
                var hwnd = helper.Handle;

                // Set window position to cover only the primary screen
                var primaryScreen = System.Windows.Forms.Screen.PrimaryScreen;
                var workingArea = primaryScreen.WorkingArea;
                
                SetWindowPos(hwnd, HWND_TOPMOST, 
                    workingArea.Left, workingArea.Top, 
                    workingArea.Width, workingArea.Height, 
                    SWP_SHOWWINDOW);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error in OnSourceInitialized: {ex.Message}");
            }
        }

        // Additional Windows API imports for window positioning
        [DllImport("user32.dll")]
        private static extern bool SetWindowPos(IntPtr hWnd, IntPtr hWndInsertAfter, int X, int Y, int cx, int cy, uint uFlags);

        private static readonly IntPtr HWND_TOPMOST = new IntPtr(-1);
        private const uint SWP_SHOWWINDOW = 0x0040;
    }
}
