using System;
using System.Threading;
using System.Threading.Tasks;
using AnekaTaskScheduler.Data;
using System.Collections.Generic;

namespace AnekaTaskScheduler.Core
{
    public class Scheduler
    {
        private readonly DatabaseManager _dbManager;
        private CancellationTokenSource _cts;

        public event Action<string> OnLogMessage;
        public event Action OnQueueUpdated;

        public Scheduler(DatabaseManager dbManager)
        {
            _dbManager = dbManager;
        }

        public void Start()
        {
            _cts = new CancellationTokenSource();
            Log("Scheduler started. Polling database for pending tasks...");
            Task.Run(() => PollingLoop(_cts.Token));
        }

        public void Stop()
        {
            _cts?.Cancel();
            Log("Scheduler stopped.");
        }

        private async Task PollingLoop(CancellationToken token)
        {
            while (!token.IsCancellationRequested)
            {
                try
                {
                    var pendingTasks = _dbManager.GetPendingTasks();
                    foreach (var task in pendingTasks)
                    {
                        if (token.IsCancellationRequested) break;

                        // Mark as running
                        _dbManager.UpdateTaskStatus(task.Id, AnekaTaskScheduler.Data.TaskStatus.Running);
                        OnQueueUpdated?.Invoke();
                        Log($"Task {task.Id} ('{task.TaskName}') picked up. Routing to {task.Type} model...");

                        // Execute
                        ExecuteTask(task);
                    }
                }
                catch (Exception ex)
                {
                    Log($"Scheduler Error: {ex.Message}");
                }

                await Task.Delay(2000, token); // Poll every 2 seconds
            }
        }

        private void ExecuteTask(TaskItem task)
        {
            try
            {
                string result = "";
                switch (task.Type)
                {
                    case TaskType.Thread:
                        var threadConnector = new ThreadModelConnector();
                        result = threadConnector.SubmitTask(task);
                        break;
                    case TaskType.MapReduce:
                        var mrConnector = new MapReduceModelConnector();
                        result = mrConnector.SubmitTask(task);
                        break;
                    case TaskType.ParameterSweep:
                        var psConnector = new ParameterSweepConnector();
                        result = psConnector.SubmitTask(task);
                        break;
                }

                Log($"Task {task.Id} completed successfully. Result: {result}");
                _dbManager.UpdateTaskStatus(task.Id, AnekaTaskScheduler.Data.TaskStatus.Completed, result);
            }
            catch (Exception ex)
            {
                Log($"Task {task.Id} failed. Error: {ex.Message}");
                _dbManager.UpdateTaskStatus(task.Id, AnekaTaskScheduler.Data.TaskStatus.Failed, ex.Message);
            }
            finally
            {
                OnQueueUpdated?.Invoke();
            }
        }

        private void Log(string message)
        {
            OnLogMessage?.Invoke($"[{DateTime.Now:HH:mm:ss}] {message}");
        }
    }
}
