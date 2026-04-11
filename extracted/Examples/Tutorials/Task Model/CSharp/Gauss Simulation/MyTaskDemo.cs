// File: MyTaskDemo.cs
using System;
using System.Threading;
using System.Collections.Generic;

using Aneka.Entity;
using Aneka.Tasks;
using Aneka.Security;
using Aneka.Data.Entity;
using Aneka.Security.Windows;


namespace Aneka.Examples.TaskDemo
{
    /// <summary>
    /// Class MyTask. Simple task function wrapping
    /// the Gaussian normal distribution. It computes
    /// the value of a given point.
    /// </summary>
    [Serializable]
    public class MyTask : ITask
    {
        /// <summary>
        /// value where to calculate the 
        /// Gaussian normal distribution.
        /// </summary>
        private double x;
        /// <summary>
        /// Gets, sets the value where to calculate
        /// the Gaussian normal distribution.
        /// </summary>
        public double X
        { get { return this.x; } set { this.x = value; } }
        /// <summary>
        /// value where to calculate the 
        /// Gaussian normal distribution.
        /// </summary>
        private double result;
        /// <summary>
        /// Gets, sets the value where to calculate
        /// the Gaussian normal distribution.
        /// </summary>
        public double Result
        {
            get { return this.result; }
            set { this.result = value; }
        }

        /// <summary>
        /// Creates an instance of MyTask.
        /// </summary>
        public MyTask() { }

        #region ITask Members
        /// <summary>     
        /// Evaluate the Gaussian normal distribution
        /// for the given value of x.
        /// </summary>
        public void Execute()
        {
            this.result = (1 / (Math.Sqrt(2 * Math.PI))) *
                                  Math.Exp(-(this.x * this.x) / 2);
            
            Console.WriteLine("{0} : {1}", this.X, this.Result);
                
        }
        #endregion
    }

    /// <summary>
    /// Class MyTaskDemo. Simple Driver application
    /// that shows how to create tasks and submit
    /// them to the grid, getting back the results
    /// and handle task resubmission along with the
    /// proper synchronization.
    /// </summary>
    class MyTaskDemo
    {
        /// <summary>
        /// failed task counter	
        /// </summary>
        private static int failed;
        /// <summary>
        /// completed task counter	
        /// </summary>
        private static int completed;
        /// <summary>
        /// total number of tasks submitted	
        /// </summary>
        private static int total;

        /// <summary>
        /// Dictionary containing sampled data
        /// </summary>
        private static Dictionary<double, double> samples;

        /// <summary>
        /// synchronization object	
        /// </summary>
        private static object synchLock;
        /// <summary>
        /// sempahore used to wait for application 
        /// termination	
        /// </summary>
        private static AutoResetEvent semaphore;
        /// <summary>
        /// application instance
        /// </summary>
        private static AnekaApplication<AnekaTask, TaskManager> app;

        /// <summary>
        /// boolean flag indicating which task failure
        /// management strategy to use. If true the Log Only
        /// strategy will be applied, if false the Full Care	
        /// strategy will be applied.
        /// </summary>
        private static bool bLogOnly = false;

        /// <summary>
        /// Program entry point.
        /// </summary>
        /// <param name="args">program arguments</param>
        public static void Main(string[] args)
        {
            try
            {
                // [CV] NOTE: start the logger in advance.
                //
                Logger.Start();

                if (args.Length < 1)
                {
                    Console.WriteLine("Usage TaskDemo [master-url] [username] [password]");
                    return;
                }
                Console.WriteLine("Setting Up Aneka Application..");
                app = Setup(args);

                // create task instances and wrap them
                // into AnekaTask instances
                double step = 1.0;
                double min = -2.0;
                double max = 2.0;

                // initialize trace variables.
                total = (int)((max - min) / step) + 1;
                completed = 0;
                failed = 0;
                samples = new Dictionary<double, double>();

                // initialize synchronization data.
                synchLock = new object();
                semaphore = new AutoResetEvent(false);

                // attach events to the grid application
                AttachEvents(app);
                Console.WriteLine("Submitting {0} tasks...", total);

                while (min <= max)
                {
                    // create a task instance
                    MyTask task = new MyTask();
                    task.X = min;
                    samples.Add(task.X, double.NaN);


                    // wrap the task instance into a AnekaTask
                    AnekaTask gt = new AnekaTask(task);
                    // submit the execution
                    app.ExecuteWorkUnit(gt);

                    min += step;
                }
                Console.WriteLine("Waiting for termination...");
                semaphore.WaitOne();
                Console.WriteLine("Application finished. Press any key to quit.");
                Console.ReadLine();
            }
            catch (Exception ex)
            {
                Console.WriteLine("Unhandled exception: ");
                Console.WriteLine(" Message: {0}", ex.Message);
                Console.WriteLine(" Type: {0}", ex.GetType().FullName);
                Console.WriteLine(" Source: {0}", ex.StackTrace);
                Console.WriteLine(" StackTrace:");
                Console.WriteLine("  {0}", ex.StackTrace);
                Console.WriteLine("Application terminated unexpectedly.");

                string path = Util.GetProjectDir("Gauss", true);
                path = System.IO.Path.Combine(path, IOUtil.GetErrorLogFileName());
                IOUtil.DumpErrorReport(path, ex, "Aneka Task Demo - Error log");

                Console.WriteLine("Error log saved to: {0}", path);
            }
            finally 
            {
                // [CV] NOTE: Stop the logger instance...
                //
                Logger.Stop();
            }
        }

        #region Helper Methods
        /// <summary>
        /// AnekaApplication Setup helper method. Creates and
        /// configures the AnekaApplication instance.
        /// </summary>
        /// <param name="args">program arguments</param>
        private static AnekaApplication<AnekaTask, TaskManager>
               Setup(string[] args)
        {
            
            Configuration conf = new Configuration(); // Configuration.GetConfiguration();

            string username = args.Length > 1 ? args[1] : null;
            string password = args.Length > 2 ? args[2] : string.Empty;
 
            // ensure that SingleSubmission is set to false
            // and that ResubmitMode to MANUAL.
            conf.SchedulerUri = new Uri(args[0]);
            conf.SingleSubmission = false;
            conf.ResubmitMode = ResubmitMode.MANUAL;
            conf.Workspace = Util.GetProjectDir("Gauss", true);
            if (username != null)
            {
                conf.UserCredential = new UserCredentials(username, password);
            }
            conf.UseFileTransfer = false;

            AnekaApplication<AnekaTask, TaskManager> app =
                    new AnekaApplication<AnekaTask, TaskManager>
                        ("MyTaskDemo", conf);

            if (args.Length == 1)
            {
                bLogOnly = (args[0] == "LogOnly" ? true : false);
            }
            return app;
        }
        /// <summary>
        /// Attaches the events to the given instance
        /// of the AnekaApplication class.
        /// </summary>
        /// <param name="app">grid application</param>
        private static void AttachEvents(
                    AnekaApplication<AnekaTask, TaskManager> app)
        {
            // registering with the WorkUnitFinished event
            app.WorkUnitFinished +=
                new EventHandler<WorkUnitEventArgs<AnekaTask>>
                    (OnWorkUnitFinished);
            // registering with the WorkUnitFinished event
            app.WorkUnitFailed +=
                new EventHandler<WorkUnitEventArgs<AnekaTask>>
                    (OnWorkUnitFailed);
            // registering with the ApplicationFinished event
            app.ApplicationFinished +=
                new EventHandler<ApplicationEventArgs>(OnApplicationFinished);
        }
        /// <summary>
        /// Dumps the results to the console along with
        /// some information about the task failed and
        /// the tasks used.
        /// </summary>
        private static void ShowResults()
        {
            // we do not need to lock anymore			
            // the samples dictionary because the
            // asynchronous events are finished then
            // there is no risk of races.					
            Console.WriteLine("Results");
            foreach (KeyValuePair<double, double> sample in samples)
            {
                Console.WriteLine("{0}\t{1}", sample.Key,
                                       sample.Value);
            }
            Console.WriteLine("Tasks Failed: " + failed);
            string strategy = bLogOnly ? "Log Only" : "Full Care";
            Console.WriteLine("Strategy Used: " + strategy);
        }
        #endregion

        #region Event Handler Methods
        /// <summary>
        /// Handles the WorkUnitFailed event.
        /// </summary>
        /// <param name="sender">event source</param>
        /// <param name="args">event arguments</param>
        public static void OnWorkUnitFailed
            (object sender, WorkUnitEventArgs<AnekaTask> args)
        {
            if (bLogOnly == true)
            {
                // Log Only strategy: we have to simply
                // record the failure and decrease the
                // number of total task by one unit.
                lock (synchLock)
                {
                    total = total - 1;
                    // was this the last task?
                    if (total == completed)
                    {
                        app.StopExecution();
                    }
                    failed = failed + 1;
                }
            }
            else
            {
                // Full Care strategy: we have to resubmit
                // the task. We can do this only if we have
                // enough information to resubmit it otherwise
                // we switch to the LogOnly strategy for this
                // task.
                AnekaTask submitted = args.WorkUnit;
                if ((submitted != null) &&
                    (submitted.UserTask != null))
                {
                    MyTask task = submitted.UserTask as MyTask;
                    AnekaTask gt = new AnekaTask(task);
                    app.ExecuteWorkUnit(gt);
                }
                else
                {
                    // oops we have to use Log Only.
                    lock (synchLock)
                    {
                        total = total - 1;
                        // was this the last task?
                        if (total == completed)
                        {
                            app.StopExecution();
                        }
                        failed = failed + 1;
                    }

                }
            }
        }
        /// <summary>
        /// Handles the WorkUnitFinished event.
        /// </summary>
        /// <param name="sender">event source</param>
        /// <param name="args">event arguments</param>
        public static void OnWorkUnitFinished
            (object sender, WorkUnitEventArgs<AnekaTask> args)
        {
            // unwrap the task data
            MyTask task = args.WorkUnit.UserTask as MyTask;
            lock (synchLock)
            {
                // collect the result
                samples[task.X] = task.Result;
                // increment the counter
                completed = completed + 1;

                Console.WriteLine("Completed so far {0}, Total to complete {1}", completed, total);
                // was this the last?
                if (total == completed)
                {
                    app.StopExecution();
                }
            }
        }
        /// <summary>
        /// Handles the ApplicationFinished event.
        /// </summary>
        /// <param name="sender">event source</param>
        /// <param name="args">event arguments</param>
        public static void
               OnApplicationFinished(object sender, ApplicationEventArgs args)
        {
            // display results
            ShowResults();
            // release the semaphore
            // in this way the main thread can terminate
            semaphore.Set();
        }

        #endregion
    }
}
