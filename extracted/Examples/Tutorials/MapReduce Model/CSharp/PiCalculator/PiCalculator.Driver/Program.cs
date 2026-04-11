using System;
using System.Collections.Generic;
using System.IO;
using System.Threading;

using Aneka.MapReduce.IO;
using Aneka.MapReduce;
using Aneka.Entity;
using Aneka.Security;

namespace Aneka.Examples.MapReduce.PiCalculator
{
    /// <summary>
    /// Class <i><b>Program</b></i>. Main application driver of the PiCalculator application.
    /// </summary>
    class Program
    {
        /// <summary>
        /// Reference to the configuration object.
        /// </summary>
        static Configuration configuration = null;
        /// <summary>
        /// Location of the configuration file.
        /// </summary>
        static string configurationFileLocation = "conf.xml";
        /// <summary>
        /// Number of mapper to use.
        /// </summary>
        static long numberOfMaps = 1;
        /// <summary>
        /// Number of samples to take.
        /// </summary>
        static long numberOfSamples = 1;


        /// <summary>
        /// Processes the arguments given to the application and according
        /// to the parameters read runs the application or shows the help.
        /// </summary>
        /// <param name="args">program arguments</param>
        static void Main(string[] args)
        {

            try
            {
                // [CV] NOTE: ok let's start the logger in advance.
                //
                //
                Logger.Start();

                // Uncomment to attach debugger
                // Console.WriteLine("Attach debugger and press any key to continue...");
                // Console.ReadLine();

                if (args.Length != 6)
                {
                    Usage();
                }
                else
                {
                    Program.ProcessArgs(args);

                    if (numberOfSamples <= 0)
                    {
                        Console.WriteLine("Please specify Map task number!");
                        Usage();
                    }
                    else if (numberOfMaps <= 0)
                    {
                        Console.WriteLine("Please specify sample number!");
                        Usage();
                    }
                    else
                    {
                        //create an aneka configuration
                        Configuration configuration = Configuration.GetConfiguration(args[1]);

                        if (string.IsNullOrEmpty(configuration.Workspace) == true)
                        {
                            configuration.Workspace = Util.GetProjectDir("PiCalculator", true);
                        }
                        else 
                        {
                            configuration.Workspace = Util.ExpandVariables(configuration.Workspace);
                        }
                        
                        string rootedPath =
                            Path.IsPathRooted(configuration.Workspace) ? configuration.Workspace : Path.GetFullPath(configuration.Workspace);
                        // [CV] NOTE: ensures the existence of the workspace
                        //            directory.
                        //
                        IOUtil.CreateDirectory(rootedPath, false);

                        for (int idx = 0; idx < numberOfMaps; idx++)
                        {
                            string input = Path.Combine(rootedPath, "source-" + idx);
                            SeqWriter writer = new SeqWriter(input);
                            writer.Append(numberOfSamples, (long)0);
                            writer.Close();
                        }

                        MapReduceApplication<PiMapper, PiReducer> application =
                            new MapReduceApplication<PiMapper, PiReducer>("PiCalculator", configuration);

                        Console.WriteLine("Application is running");
                        application.InvokeAndWait(new EventHandler<ApplicationEventArgs>(OnApplicationFinished));

                        // [CV] NOTE: we clean the content of the input path.
                        //
                        for (int idx = 0; idx < numberOfMaps; idx++) 
                        {
                            string input = Path.Combine(rootedPath, "source-" + idx);
                            File.Delete(input);
                        }
                        Directory.Delete(Path.Combine(rootedPath, "output"), true);
                    }
                
                }
            }
            catch(Exception ex)
            {
                Console.WriteLine("Unhandled exception: ");
                Console.WriteLine(" Message: {0}", ex.Message);
                Console.WriteLine(" Type: {0}", ex.GetType().FullName);
                Console.WriteLine(" Source: {0}", ex.StackTrace);
                Console.WriteLine(" StackTrace:");
                Console.WriteLine("  {0}", ex.StackTrace);
                Console.WriteLine("Application terminated unexpectedly.");
                
                string path = Util.GetProjectDir("PiCalculator", true);
                path = System.IO.Path.Combine(path, IOUtil.GetErrorLogFileName());
                IOUtil.DumpErrorReport(path, ex, "Aneka PiCalculator Demo - Error log");

                Console.WriteLine("Error log saved to: {0}", path);
            }
            finally 
            { 
                // [CV] NOTE: all threads gone hopefully... stop the logger.
                //
                Logger.Stop();
            }
        }

        /// <summary>
        /// Hooks the ApplicationFinished events and Process the results
        /// if the application has been successful.
        /// </summary>
        /// <param name="sender">event source</param>
        /// <param name="finish">event information</param>
        public static void OnApplicationFinished(object sender, ApplicationEventArgs finish)
        {
            if (finish.Exception != null)
            {
                Console.WriteLine(finish.Exception.Message);
            }
            else
            {
                IList<string> results = (IList<string>)finish.Data;
                if (results.Count > 0)
                {
                    foreach (string result in results)
                    {
                        SeqReader reader = new SeqReader(result, typeof(long), typeof(long));

                        long numInside = -1;
                        if (reader.HaxNext())
                        {
                            //string word = (string)reader.NextKey();
                            numInside = (long)reader.NextValue();
                        }
                        reader.Close();

                        if (numInside > 0)
                        {
                            double estimate = (double)(numInside * 4.0) / (numberOfMaps * numberOfSamples);

                            Console.WriteLine("Pi: {0}", estimate);
                        }
                        else 
                        {
                            Console.WriteLine("Pi: <not found>");
                        }
                    }
                }
                else 
                {
                    Console.WriteLine("Unexpected error: cannot download output files.");
                }
            }
            Console.WriteLine("Press enter to finish!");
            Console.ReadLine();
        }
        /// <summary>
        /// Processes the arguments given to the application and according
        /// to the parameters read runs the application or shows the help.
        /// </summary>
        /// <param name="args">program arguments</param>
        static void ProcessArgs(string[] args)
        {
            for (int i = 0; i < args.Length; i++)
            {
                switch (args[i])
                {
                    case "-c":
                        i++;
                        configurationFileLocation = args[i];
                        break;

                    case "-n":
                        i++;
                        numberOfMaps = int.Parse(args[i]);
                        break;

                    case "-s":
                        i++;
                        numberOfSamples = long.Parse(args[i]);
                        break;
                    default:
                        break;
                }
            }
        }
        /// <summary>
        /// Displays a simple informative message explaining the usage of the
        /// application.
        /// </summary>
        static void Usage()
        {
            Console.WriteLine("MapReduce.PiCalculator v1.0: A Pi calculator based on MapReduced and powered by Aneka");
            Console.WriteLine("Copyright @ 2010 Manjrasoft Pty.");
            Console.WriteLine();
            Console.WriteLine("usage: MapReduce.PiCalculator -c configuration_file -n no_of_maps -s no_of_samples");
            Console.WriteLine("where: ");
            Console.WriteLine(" configuration_file : path to the configuration file.");
            Console.WriteLine(" no_of_maps : the number of map tasks.");
            Console.WriteLine(" no_of_samples : the number of samples.");
            Console.WriteLine();
        }
    }
}
