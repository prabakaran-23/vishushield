using System;
using System.Linq;
using System.Windows;
using System.Windows.Input;
using System.Windows.Forms;
using VisuShield.Services;

namespace VisuShield
{
    /// <summary>
    /// Control panel specifically designed for projector privacy protection
    /// </summary>
    public partial class ProjectorControlPanel : Window
    {
        private readonly ProjectorBlurService _blurService;
        private readonly WindowTracker _windowTracker;
        private readonly DisplayManager _displayManager;

        public event EventHandler<string> AppNameChanged;

        public ProjectorControlPanel(ProjectorBlurService blurService, WindowTracker windowTracker, DisplayManager displayManager)
        {
            _blurService = blurService ?? throw new ArgumentNullException(nameof(blurService));
            _windowTracker = windowTracker ?? throw new ArgumentNullException(nameof(windowTracker));
            _displayManager = displayManager ?? throw new ArgumentNullException(nameof(displayManager));
            
            InitializeComponent();
            
            // Make window draggable
            this.MouseDown += (sender, e) =>
            {
                if (e.ChangedButton == MouseButton.Left)
                    this.DragMove();
            };
            
            // Initialize display
            InitializeDisplay();
            UpdateStatus();
        }

        private void InitializeDisplay()
        {
            try
            {
                // Set up event handlers
                _displayManager.ProjectorConnected += OnProjectorConnected;
                _displayManager.ProjectorDisconnected += OnProjectorDisconnected;
                
                // Initial status update
                UpdateProjectorStatus();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error initializing display: {ex.Message}");
            }
        }

        private void UpdateStatus()
        {
            UpdateProjectorStatus();
            UpdateBlurStatus();
        }

        private void UpdateProjectorStatus()
        {
            try
            {
                var projector = _displayManager.GetProjector();
                if (projector != null)
                {
                    ProjectorStatusText.Text = $"Connected: {projector.DisplayName}";
                    ProjectorInfoText.Text = $"{projector.Screen.Bounds.Width}x{projector.Screen.Bounds.Height} at ({projector.Screen.Bounds.X}, {projector.Screen.Bounds.Y})";
                    ProjectorStatusText.Foreground = new System.Windows.Media.SolidColorBrush(System.Windows.Media.Colors.Green);
                }
                else
                {
                    ProjectorStatusText.Text = "No projector detected";
                    ProjectorInfoText.Text = "Connect a projector or external display to enable privacy protection";
                    ProjectorStatusText.Foreground = new System.Windows.Media.SolidColorBrush(System.Windows.Media.Colors.Orange);
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error updating projector status: {ex.Message}");
            }
        }

        private void UpdateBlurStatus()
        {
            try
            {
                if (_blurService.IsBlurEnabled)
                {
                    BlurStatusText.Text = "Enabled";
                    BlurStatusText.Foreground = new System.Windows.Media.SolidColorBrush(System.Windows.Media.Colors.Green);
                    ToggleBlurButton.Content = "Disable Blur";
                    ToggleBlurButton.Background = new System.Windows.Media.SolidColorBrush(System.Windows.Media.Colors.Orange);
                }
                else
                {
                    BlurStatusText.Text = "Disabled";
                    BlurStatusText.Foreground = new System.Windows.Media.SolidColorBrush(System.Windows.Media.Colors.Gray);
                    ToggleBlurButton.Content = "Enable Blur";
                    ToggleBlurButton.Background = new System.Windows.Media.SolidColorBrush(System.Windows.Media.Colors.Green);
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error updating blur status: {ex.Message}");
            }
        }

        private void OnProjectorConnected(object sender, DisplayManager.DisplayInfo projector)
        {
            Dispatcher.Invoke(() =>
            {
                UpdateProjectorStatus();
            });
        }

        private void OnProjectorDisconnected(object sender, DisplayManager.DisplayInfo projector)
        {
            Dispatcher.Invoke(() =>
            {
                UpdateProjectorStatus();
            });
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

        private void ToggleBlurButton_Click(object sender, RoutedEventArgs e)
        {
            _blurService.ToggleBlur();
            UpdateBlurStatus();
        }

        private void CloseButton_Click(object sender, RoutedEventArgs e)
        {
            this.Close();
        }

        protected override void OnSourceInitialized(EventArgs e)
        {
            base.OnSourceInitialized(e);
            
            try
            {
                // Add window shadow effect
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
    }
}
