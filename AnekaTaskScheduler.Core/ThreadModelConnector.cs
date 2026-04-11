using System;
using AnekaTaskScheduler.Data;
using System.Threading;

namespace AnekaTaskScheduler.Core
{
    // The Aneka IThread interface simulation (User will have Aneka.Thread.IThread from Aneka SDK)
    public interface IAnekaThread
    {
        void Execute();
    }

    [Serializable]
    public class MyThreadTask : IAnekaThread
    {
        private string payload;
        public string Output { get; private set; }

        public MyThreadTask(string payload)
        {
            this.payload = payload;
        }

        public void Execute()
        {
            // Actual Work Payload
            Thread.Sleep(2000); // simulate delay
            Output = "Thread Processed Payload: " + payload;
        }
    }

    public class ThreadModelConnector
    {
        public string SubmitTask(TaskItem taskData)
        {
            var conf = AnekaConnectionFactory.GetConfiguration();
            
            // In a real Aneka environment:
            // using (ThreadApplication<MyThreadTask, ThreadManager> app = new ThreadApplication<MyThreadTask, ...>())
            // { app.Submit(new MyThreadTask(taskData.Payload)); app.WaitForCompletion(); return task.Output; }
            
            // Simulated execution logic that runs exactly as Aneka would locally:
            var task = new MyThreadTask(taskData.Payload);
            task.Execute();
            
            return task.Output ?? "Success";
        }
    }
}
