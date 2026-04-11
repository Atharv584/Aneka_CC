using System;
using AnekaTaskScheduler.Data;
using System.Threading;

namespace AnekaTaskScheduler.Core
{
    [Serializable]
    public class SweepTask
    {
        private string payload;
        public string Output { get; private set; }

        public SweepTask(string payload)
        {
            this.payload = payload;
        }

        public void Execute(int paramValue)
        {
            Thread.Sleep(1000); 
            Output = $"Sweep Result for param {paramValue}: {payload}_{paramValue}";
        }
    }

    public class ParameterSweepConnector
    {
        public string SubmitTask(TaskItem taskData)
        {
            var conf = AnekaConnectionFactory.GetConfiguration();
            
            // Simulate Aneka Parameter Sweep model over an integer range (e.g., 1 to 5)
            string overallResult = "";
            for(int i = 1; i <= 5; i++)
            {
                var task = new SweepTask(taskData.Payload);
                task.Execute(i);
                overallResult += task.Output + "; ";
            }
            
            return overallResult;
        }
    }
}
