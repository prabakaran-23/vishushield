using System;
using System.Windows;
using System.Windows.Interop;
using System.Runtime.InteropServices;
using System.Windows.Forms;

namespace VisuShield
{
    /// <summary>
    /// Blur overlay window specifically for the projector display
    /// </summary>
    public partial class ProjectorBlurWindow : Window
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

        [DllImport("user32.dll")]
        private static extern bool SetWindowPos(IntPtr hWnd, IntPtr hWndInsertAfter, int X, int Y, int cx, int cy, uint uFlags);

        private static readonly IntPtr HWND_TOPMOST = new IntPtr(-1);
        private const uint SWP_SHOWWINDOW = 0x0040;

        public ProjectorBlurWindow()
        {
            InitializeComponent();
            SetupWindow();
        }

        private void SetupWindow()
        {
            try
            {
                // Make window click-through and transparent
                this.Loaded += OnWindowLoaded;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error setting up projector blur window: {ex.Message}");
            }
        }

        public void SetProjectorScreen(Screen projectorScreen)
        {
            try
            {
                if (projectorScreen == null)
                    return;

                // Position window to cover the entire projector screen
                this.Left = projectorScreen.Bounds.Left;
                this.Top = projectorScreen.Bounds.Top;
                this.Width = projectorScreen.Bounds.Width;
                this.Height = projectorScreen.Bounds.Height;

                System.Diagnostics.Debug.WriteLine($"Projector blur positioned at: {projectorScreen.Bounds}");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error setting projector screen: {ex.Message}");
            }
        }

        private void OnWindowLoaded(object sender, RoutedEventArgs e)
        {
            try
            {
                // Get window handle
                var helper = new WindowInteropHelper(this);
                var hwnd = helper.Handle;

                // Make window click-through and always on top
                var exStyle = GetWindowLong(hwnd, GWL_EXSTYLE);
                SetWindowLong(hwnd, GWL_EXSTYLE, exStyle | WS_EX_TRANSPARENT | WS_EX_LAYERED);

                // Set window transparency
                SetLayeredWindowAttributes(hwnd, 0, 220, 0x00000002); // LWA_ALPHA
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error configuring projector blur window: {ex.Message}");
            }
        }

        protected override void OnSourceInitialized(EventArgs e)
        {
            base.OnSourceInitialized(e);
            
            try
            {
                // Ensure window stays on top of projector screen
                var helper = new WindowInteropHelper(this);
                var hwnd = helper.Handle;

                // Set window to be always on top
                SetWindowPos(hwnd, HWND_TOPMOST, 0, 0, 0, 0, 
                    SWP_SHOWWINDOW | 0x0001 | 0x0002); // SWP_NOSIZE | SWP_NOMOVE
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error in OnSourceInitialized: {ex.Message}");
            }
        }
    }
}
