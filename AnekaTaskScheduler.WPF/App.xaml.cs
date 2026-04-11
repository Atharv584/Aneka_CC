using System;
using System.Windows;
using AnekaTaskScheduler.Data;
using System.IO;

namespace AnekaTaskScheduler.WPF
{
    public partial class App : Application
    {
        public static DatabaseManager DatabaseManager { get; private set; }

        protected override void OnStartup(StartupEventArgs e)
        {
            base.OnStartup(e);
            string dbPath = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "AnekaTasks.sqlite");
            DatabaseManager = new DatabaseManager(dbPath);
        }
    }
}
