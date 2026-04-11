using System;

namespace AnekaTaskScheduler.Data
{
    public enum TaskType
    {
        Thread,
        MapReduce,
        ParameterSweep
    }

    public enum TaskStatus
    {
        Pending,
        Running,
        Completed,
        Failed
    }

    public class TaskItem
    {
        public string Id { get; set; } = Guid.NewGuid().ToString();
        public string TaskName { get; set; }
        public TaskType Type { get; set; }
        public TaskStatus Status { get; set; }
        public string Payload { get; set; }
        public string Result { get; set; }
        public DateTime CreatedAt { get; set; } = DateTime.Now;
        public DateTime? CompletedAt { get; set; }
    }
}
