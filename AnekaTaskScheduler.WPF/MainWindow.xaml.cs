using System;
using System.Windows;
using System.Windows.Controls;
using AnekaTaskScheduler.Data;
using AnekaTaskScheduler.Core;

namespace AnekaTaskScheduler.WPF
{
    public partial class MainWindow : Window
    {
        private Scheduler _scheduler;

        public MainWindow()
        {
            InitializeComponent();
            Loaded += MainWindow_Loaded;
            Closing += MainWindow_Closing;
        }

        private void MainWindow_Loaded(object sender, RoutedEventArgs e)
        {
            Log("Initializing Dashboard...");
            RefreshGrid();

            _scheduler = new Scheduler(App.DatabaseManager);
            _scheduler.OnLogMessage += Log;
            _scheduler.OnQueueUpdated += () => Dispatcher.Invoke(RefreshGrid);
            
            _scheduler.Start();
        }

        private void MainWindow_Closing(object sender, System.ComponentModel.CancelEventArgs e)
        {
            _scheduler?.Stop();
        }

        private void BtnSubmit_Click(object sender, RoutedEventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtJobName.Text))
            {
                MessageBox.Show("Please enter a Job Name.", "Validation", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            var typeTag = (cmbTaskType.SelectedItem as ComboBoxItem)?.Tag?.ToString() ?? "Thread";
            TaskType type = (TaskType)Enum.Parse(typeof(TaskType), typeTag);

            var task = new TaskItem
            {
                TaskName = txtJobName.Text,
                Type = type,
                Status = TaskStatus.Pending,
                Payload = txtPayload.Text ?? ""
            };

            App.DatabaseManager.AddTask(task);
            Log($"Queued Task: {task.TaskName} [{task.Type}]");
            
            txtJobName.Clear();
            txtPayload.Clear();
            RefreshGrid();
        }

        private void RefreshGrid()
        {
            var allTasks = App.DatabaseManager.GetAllTasks();
            gridTasks.ItemsSource = allTasks;
        }

        private void Log(string msg)
        {
            Dispatcher.Invoke(() =>
            {
                txtLogs.AppendText(msg + Environment.NewLine);
                txtLogs.ScrollToEnd();
            });
        }
    }
}
