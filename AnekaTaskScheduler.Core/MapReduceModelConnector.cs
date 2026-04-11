using System;
using AnekaTaskScheduler.Data;
using System.Threading;

namespace AnekaTaskScheduler.Core
{
    // Represents an Aneka ITask
    public interface IAnekaTask
    {
        void Execute();
    }

    [Serializable]
    public class MyMapReduceTask : IAnekaTask
    {
        private string payload;
        public string Output { get; private set; }

        public MyMapReduceTask(string payload)
        {
            this.payload = payload;
        }

        public void Execute()
        {
            // Mapper logic
            string[] words = payload.Split(' ');
            
            // Reducer logic (count words)
            Output = $"MapReduce Result: {words.Length} words found.";
            Thread.Sleep(2500); // simulate MR overhead
        }
    }

    public class MapReduceModelConnector
    {
        public string SubmitTask(TaskItem taskData)
        {
            var conf = AnekaConnectionFactory.GetConfiguration();
            
            // Simulated Aneka MapReduce submission
            var task = new MyMapReduceTask(taskData.Payload);
            task.Execute();
            
            return task.Output ?? "MR Success";
        }
    }
}
