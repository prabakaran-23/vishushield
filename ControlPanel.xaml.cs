using System;
using System.Linq;
using System.Windows;
using System.Windows.Input;
using System.Windows.Forms;
using VisuShield.Services;

namespace VisuShield
{
    /// <summary>
    /// Floating control panel for configuring the protected application
    /// </summary>
    public partial class ControlPanel : Window
    {
        private readonly BlurOverlayService _blurService;
        private readonly WindowDetectorService _windowDetector;

        public event EventHandler<string> AppNameChanged;
        public event EventHandler<Screen> MonitorChanged;

        public ControlPanel(BlurOverlayService blurService, WindowDetectorService windowDetector)
        {
            _blurService = blurService ?? throw new ArgumentNullException(nameof(blurService));
            _windowDetector = windowDetector ?? throw new ArgumentNullException(nameof(windowDetector));
            
            InitializeComponent();
            
            // Make window draggable
            this.MouseDown += (sender, e) =>
            {
                if (e.ChangedButton == MouseButton.Left)
                    this.DragMove();
            };
            
            // Initialize monitor selection
            InitializeMonitorSelection();
        }

        private void AppNameTextBox_TextChanged(object sender, System.Windows.Controls.TextChangedEventArgs e)
        {
            // Enable/disable apply button based on text content
            ApplyButton.IsEnabled = !string.IsNullOrWhiteSpace(AppNameTextBox.Text);
        }

        private void AppNameTextBox_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                ApplyButton_Click(sender, e);
            }
            else if (e.Key == Key.Escape)
            {
                this.Close();
            }
        }

        private void ApplyButton_Click(object sender, RoutedEventArgs e)
        {
            var appName = AppNameTextBox.Text.Trim();
            if (!string.IsNullOrEmpty(appName))
            {
                AppNameChanged?.Invoke(this, appName);
                this.Close();
            }
        }

        private void ClearButton_Click(object sender, RoutedEventArgs e)
        {
            AppNameTextBox.Text = "";
            AppNameChanged?.Invoke(this, "");
        }

        private void CloseButton_Click(object sender, RoutedEventArgs e)
        {
            this.Close();
        }

        protected override void OnSourceInitialized(EventArgs e)
        {
            base.OnSourceInitialized(e);
            
            // Add window shadow effect
            try
            {
                var helper = new System.Windows.Interop.WindowInteropHelper(this);
                var source = System.Windows.Interop.HwndSource.FromHwnd(helper.Handle);
                source?.AddHook(WndProc);
            }
            catch
            {
                // Ignore if shadow effect fails
            }
        }

        private IntPtr WndProc(IntPtr hwnd, int msg, IntPtr wParam, IntPtr lParam, ref bool handled)
        {
            const int WM_NCHITTEST = 0x0084;
            const int HTCLIENT = 1;
            const int HTCAPTION = 2;

            if (msg == WM_NCHITTEST)
            {
                var point = new System.Drawing.Point(
                    (int)(lParam.ToInt32() & 0xFFFF),
                    (int)(lParam.ToInt32() >> 16));

                var screenPoint = PointFromScreen(new System.Windows.Point(point.X, point.Y));
                var element = InputHitTest(screenPoint);

                if (element == null || element is System.Windows.Controls.TextBox)
                {
                    handled = true;
                    return new IntPtr(HTCLIENT);
                }
            }

            return IntPtr.Zero;
        }

        private void InitializeMonitorSelection()
        {
            try
            {
                var monitors = MonitorService.GetAvailableMonitors();
                MonitorComboBox.ItemsSource = monitors;
                
                // Select primary monitor by default
                var primaryMonitor = monitors.FirstOrDefault(m => m.IsPrimary);
                if (primaryMonitor != null)
                {
                    MonitorComboBox.SelectedItem = primaryMonitor;
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error initializing monitor selection: {ex.Message}");
            }
        }

        private void MonitorComboBox_SelectionChanged(object sender, System.Windows.Controls.SelectionChangedEventArgs e)
        {
            if (MonitorComboBox.SelectedItem is MonitorService.MonitorInfo selectedMonitor)
            {
                MonitorChanged?.Invoke(this, selectedMonitor.Screen);
            }
        }
    }
}
