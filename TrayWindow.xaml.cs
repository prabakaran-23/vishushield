using System;
using System.Windows;
using System.Windows.Controls;
using VisuShield.Services;

namespace VisuShield
{
    /// <summary>
    /// Simple tray window for VisuShield controls
    /// </summary>
    public partial class TrayWindow : Window
    {
        public event EventHandler ConfigureClicked;
        public event EventHandler BlurToggleClicked;
        public event EventHandler ForceProjectorClicked;
        public event EventHandler DisplayInfoClicked;
        public event EventHandler AboutClicked;
        public event EventHandler ExitClicked;

        public TrayWindow()
        {
            InitializeComponent();
            
            // Add context menu
            CreateContextMenu();
        }

        private void CreateContextMenu()
        {
            var contextMenu = new ContextMenu();
            
            var displayInfoItem = new MenuItem { Header = "Display Information" };
            displayInfoItem.Click += (s, e) => DisplayInfoClicked?.Invoke(this, EventArgs.Empty);
            contextMenu.Items.Add(displayInfoItem);
            
            var aboutItem = new MenuItem { Header = "About VisuShield" };
            aboutItem.Click += (s, e) => AboutClicked?.Invoke(this, EventArgs.Empty);
            contextMenu.Items.Add(aboutItem);
            
            contextMenu.Items.Add(new Separator());
            
            var exitItem = new MenuItem { Header = "Exit" };
            exitItem.Click += (s, e) => ExitClicked?.Invoke(this, EventArgs.Empty);
            contextMenu.Items.Add(exitItem);
            
            this.ContextMenu = contextMenu;
        }

        public void UpdateStatus(DisplayManager.DisplayInfo projector, bool isBlurEnabled, string allowedAppName)
        {
            try
            {
                if (projector != null)
                {
                    StatusText.Text = $"Status: Projector Connected ({projector.DisplayName})";
                    StatusText.Foreground = new System.Windows.Media.SolidColorBrush(System.Windows.Media.Colors.LightGreen);
                }
                else
                {
                    StatusText.Text = "Status: Projector Disconnected";
                    StatusText.Foreground = new System.Windows.Media.SolidColorBrush(System.Windows.Media.Colors.Orange);
                }
                
                if (!string.IsNullOrEmpty(allowedAppName))
                {
                    AppText.Text = $"Protected App: {allowedAppName}";
                }
                else
                {
                    AppText.Text = "Protected App: None";
                }
                
                BlurToggleButton.Content = isBlurEnabled ? "Disable Blur" : "Enable Blur";
                BlurToggleButton.Background = isBlurEnabled ? 
                    new System.Windows.Media.SolidColorBrush(System.Windows.Media.Colors.Orange) :
                    new System.Windows.Media.SolidColorBrush(System.Windows.Media.Colors.Green);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error updating tray window status: {ex.Message}");
            }
        }

        private void ConfigureButton_Click(object sender, RoutedEventArgs e)
        {
            ConfigureClicked?.Invoke(this, EventArgs.Empty);
        }

        private void BlurToggleButton_Click(object sender, RoutedEventArgs e)
        {
            BlurToggleClicked?.Invoke(this, EventArgs.Empty);
        }

        private void ForceProjectorButton_Click(object sender, RoutedEventArgs e)
        {
            ForceProjectorClicked?.Invoke(this, EventArgs.Empty);
        }
    }
}
