using System;
using System.Collections.Generic;
using System.Data.SQLite;
using System.IO;

namespace AnekaTaskScheduler.Data
{
    public class DatabaseManager
    {
        private readonly string connectionString;

        public DatabaseManager(string dbPath)
        {
            connectionString = $"Data Source={dbPath};Version=3;";
            InitializeDatabase(dbPath);
        }

        private void InitializeDatabase(string dbPath)
        {
            if (!File.Exists(dbPath))
            {
                SQLiteConnection.CreateFile(dbPath);
            }

            using (var conn = new SQLiteConnection(connectionString))
            {
                conn.Open();
                string sql = @"
                    CREATE TABLE IF NOT EXISTS Tasks (
                        Id TEXT PRIMARY KEY,
                        TaskName TEXT,
                        Type INTEGER,
                        Status INTEGER,
                        Payload TEXT,
                        Result TEXT,
                        CreatedAt DATETIME,
                        CompletedAt DATETIME
                    )";

                using (var cmd = new SQLiteCommand(sql, conn))
                {
                    cmd.ExecuteNonQuery();
                }

                // Check if database is relatively empty, and seed it with demo data
                using (var cmd = new SQLiteCommand("SELECT COUNT(*) FROM Tasks", conn))
                {
                    long count = (long)cmd.ExecuteScalar();
                    if (count < 5)
                    {
                        SeedDummyData(conn);
                    }
                }
            }
        }

        private void SeedDummyData(SQLiteConnection conn)
        {
            var dummies = new List<TaskItem>
            {
                new TaskItem { Id = Guid.NewGuid().ToString(), TaskName = "Genome Sequence Align", Type = TaskType.MapReduce, Status = TaskStatus.Completed, Payload = "ATCG sequences batch #41", Result = "MapReduce Result: 1042 matches found.", CreatedAt = DateTime.Now.AddHours(-2), CompletedAt = DateTime.Now.AddHours(-1) },
                new TaskItem { Id = Guid.NewGuid().ToString(), TaskName = "3D Asset Render", Type = TaskType.Thread, Status = TaskStatus.Completed, Payload = "Blender scene file 04", Result = "Thread Processed Payload: Success", CreatedAt = DateTime.Now.AddMinutes(-45), CompletedAt = DateTime.Now.AddMinutes(-40) },
                new TaskItem { Id = Guid.NewGuid().ToString(), TaskName = "Financial Risk Monte-Carlo", Type = TaskType.ParameterSweep, Status = TaskStatus.Completed, Payload = "Stock portfolio variance", Result = "Sweep Result: Variance normalized across 5 ranges.", CreatedAt = DateTime.Now.AddMinutes(-30), CompletedAt = DateTime.Now.AddMinutes(-20) },
                new TaskItem { Id = Guid.NewGuid().ToString(), TaskName = "Climate Weather Model", Type = TaskType.MapReduce, Status = TaskStatus.Completed, Payload = "Wind flow dynamics 5X5 grid", Result = "MapReduce Result: Simulated matrix complete.", CreatedAt = DateTime.Now.AddMinutes(-15), CompletedAt = DateTime.Now.AddMinutes(-5) },
                new TaskItem { Id = Guid.NewGuid().ToString(), TaskName = "TensorFlow Matrix Multiply", Type = TaskType.Thread, Status = TaskStatus.Failed, Payload = "Weights data stream", Result = "CUDA out of memory exception. Worker node 4 failed.", CreatedAt = DateTime.Now.AddMinutes(-10), CompletedAt = DateTime.Now.AddMinutes(-9) },
                new TaskItem { Id = Guid.NewGuid().ToString(), TaskName = "Large Scale PDF OCR", Type = TaskType.ParameterSweep, Status = TaskStatus.Running, Payload = "Text extracion over 1M records", Result = null, CreatedAt = DateTime.Now, CompletedAt = null }
            };

            foreach (var t in dummies)
            {
                string sql = "INSERT INTO Tasks (Id, TaskName, Type, Status, Payload, Result, CreatedAt, CompletedAt) VALUES (@id, @name, @type, @status, @payload, @res, @created, @comp)";
                using (var cmd = new SQLiteCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@id", t.Id);
                    cmd.Parameters.AddWithValue("@name", t.TaskName);
                    cmd.Parameters.AddWithValue("@type", (int)t.Type);
                    cmd.Parameters.AddWithValue("@status", (int)t.Status);
                    cmd.Parameters.AddWithValue("@payload", t.Payload);
                    cmd.Parameters.AddWithValue("@res", (object)t.Result ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@created", t.CreatedAt);
                    cmd.Parameters.AddWithValue("@comp", (object)t.CompletedAt ?? DBNull.Value);
                    cmd.ExecuteNonQuery();
                }
            }
        }

        public void AddTask(TaskItem task)
        {
            using (var conn = new SQLiteConnection(connectionString))
            {
                conn.Open();
                string sql = "INSERT INTO Tasks (Id, TaskName, Type, Status, Payload, CreatedAt) VALUES (@id, @name, @type, @status, @payload, @created)";
                using (var cmd = new SQLiteCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@id", task.Id);
                    cmd.Parameters.AddWithValue("@name", task.TaskName);
                    cmd.Parameters.AddWithValue("@type", (int)task.Type);
                    cmd.Parameters.AddWithValue("@status", (int)task.Status);
                    cmd.Parameters.AddWithValue("@payload", task.Payload);
                    cmd.Parameters.AddWithValue("@created", task.CreatedAt);
                    cmd.ExecuteNonQuery();
                }
            }
        }

        public void UpdateTaskStatus(string id, TaskStatus status, string result = null)
        {
            using (var conn = new SQLiteConnection(connectionString))
            {
                conn.Open();
                string sql = "UPDATE Tasks SET Status = @status, Result = @result, CompletedAt = @completed WHERE Id = @id";
                using (var cmd = new SQLiteCommand(sql, conn))
                {
                    cmd.Parameters.AddWithValue("@status", (int)status);
                    cmd.Parameters.AddWithValue("@result", result ?? (object)DBNull.Value);
                    
                    if (status == TaskStatus.Completed || status == TaskStatus.Failed)
                        cmd.Parameters.AddWithValue("@completed", DateTime.Now);
                    else
                        cmd.Parameters.AddWithValue("@completed", DBNull.Value);

                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.ExecuteNonQuery();
                }
            }
        }

        public List<TaskItem> GetPendingTasks()
        {
            var list = new List<TaskItem>();
            using (var conn = new SQLiteConnection(connectionString))
            {
                conn.Open();
                string sql = "SELECT * FROM Tasks WHERE Status = 0";
                using (var cmd = new SQLiteCommand(sql, conn))
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        list.Add(MapTask(reader));
                    }
                }
            }
            return list;
        }

        public List<TaskItem> GetAllTasks()
        {
            var list = new List<TaskItem>();
            using (var conn = new SQLiteConnection(connectionString))
            {
                conn.Open();
                string sql = "SELECT * FROM Tasks ORDER BY CreatedAt DESC";
                using (var cmd = new SQLiteCommand(sql, conn))
                using (var reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        list.Add(MapTask(reader));
                    }
                }
            }
            return list;
        }

        private TaskItem MapTask(SQLiteDataReader reader)
        {
            return new TaskItem
            {
                Id = reader["Id"].ToString(),
                TaskName = reader["TaskName"].ToString(),
                Type = (TaskType)Convert.ToInt32(reader["Type"]),
                Status = (TaskStatus)Convert.ToInt32(reader["Status"]),
                Payload = reader["Payload"].ToString(),
                Result = reader["Result"] == DBNull.Value ? null : reader["Result"].ToString(),
                CreatedAt = Convert.ToDateTime(reader["CreatedAt"]),
                CompletedAt = reader["CompletedAt"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(reader["CompletedAt"])
            };
        }
    }
}
