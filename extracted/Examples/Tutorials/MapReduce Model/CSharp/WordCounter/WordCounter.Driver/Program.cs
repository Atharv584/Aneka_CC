using System;
using System.Collections.Generic;
using System.Text;
using System.IO;

using Aneka.MapReduce;
using Aneka.Entity;
using Aneka.MapReduce.IO;
using System.Diagnostics;

namespace Aneka.Examples.MapReduce.WordCounter
{
    /// <summary>
    /// Class Program. Main application driver of the WordCounter application.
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
        /// Processes the arguments given to the application and according
        /// to the parameters read runs the application or shows the help.
        /// </summary>
        /// <param name="args">program arguments</param>
        static void Main(string[] args)
        {
            try
            {
                // [CV] NOTE: start the logger in advance...
                //
                Logger.Start();

                //Process the arguments
                Program.ProcessArgs(args);

                Program.SetupWorkspace();

                //configure MapReduceApplication
                MapReduceApplication<WordCountMapper, WordCountReducer> application =
                    new MapReduceApplication<WordCountMapper, WordCountReducer>("WordCounter", configuration);
               
                //invoke and wait for result
                application.InvokeAndWait(new EventHandler<Aneka.Entity.ApplicationEventArgs>(OnApplicationFinished));
            }
            catch (Exception ex)
            {
                Program.Usage();

                Console.WriteLine("Unhandled exception: ");
                Console.WriteLine(" Message: {0}", ex.Message);
                Console.WriteLine(" Type: {0}", ex.GetType().FullName);
                Console.WriteLine(" Source: {0}", ex.StackTrace);
                Console.WriteLine(" StackTrace:");
                Console.WriteLine("  {0}", ex.StackTrace);
                Console.WriteLine("Application terminated unexpectedly.");

                string path = Util.GetProjectDir("WordCounter", true);
                path = System.IO.Path.Combine(path, IOUtil.GetErrorLogFileName());
                IOUtil.DumpErrorReport(path, ex, "Aneka WordCounter Demo - Error log");

                Console.WriteLine("Error log saved to: {0}", path);
            }
            finally 
            {
                // [CV] NOTE: all threads gone, let's stop the logger.
                //
                Logger.Stop();
            }
        }
        /// <summary>
        /// Hooks the ApplicationFinished events and Process the results
        /// if the application has been successful.
        /// </summary>
        /// <param name="sender">event source</param>
        /// <param name="e">event information</param>
        static void OnApplicationFinished(object sender, Aneka.Entity.ApplicationEventArgs e)
        {
            if (e.Exception != null)
            {
                Console.WriteLine(e.Exception.Message);
            }
            else
            {
                ParseResult();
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
            Console.WriteLine("MapReduce.WordCounter v1.0: A word counter based on MapReduced and powered by Aneka");
            Console.WriteLine("Copyright @ 2010 Manjrasoft Pty.");
            Console.WriteLine();
            Console.WriteLine("usage: MapReduce.WordCounter -c configuration_file");
            Console.WriteLine("where: ");
            Console.WriteLine(" configuration_file : path to the configuration file.");
            Console.WriteLine();

        }
        /// <summary>
        /// Initializes the workspace and copies the sample files.
        /// </summary>
        static void SetupWorkspace() 
        { 
            Console.WriteLine(("Use " + Program.configurationFileLocation + ", to specify different configuration file, please use -c [config-file] option!"));
            Configuration conf = Configuration.GetConfiguration(Program.configurationFileLocation);
            if (String.IsNullOrEmpty(conf.Workspace) == true) 
            {
                conf.Workspace = Util.GetProjectDir("WordCounter", true);
            } 
            else 
            {
                conf.Workspace = Util.ExpandVariables(conf.Workspace);
            }

            string rootedPath = (Path.IsPathRooted(conf.Workspace) == true ? conf.Workspace : Path.GetFullPath(conf.Workspace));
            if (Directory.Exists(conf.Workspace) == true)
            {
                Directory.Delete(conf.Workspace, true);
            }
            Directory.CreateDirectory(conf.Workspace);

            // Copy the current sample files in the input directory
            // of our application.
            string sourceDir = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Workspace");
            string[] files = Directory.GetFiles(sourceDir, "*.mr");
            
            foreach(string source in files) 
            {
                string target = Path.Combine(conf.Workspace, Path.GetFileName(source));
                File.Copy(source, target);
            }
            Program.configuration = conf;
        }
        /// <summary>
        /// Parses the results obtained from the MapReduceApplication
        /// and dumps the them into a single file where for each key
        /// is put along with a value. Then starts the Notepad application
        /// to show the content of this file.
        /// </summary>
        static void ParseResult()
        {
            DirectoryInfo sources = null;

            string outputDir = Path.Combine(configuration.Workspace, "output");
            
            try
            {
                sources = new DirectoryInfo(outputDir);
            }
            catch (Exception ex)
            {
                Console.WriteLine("Reason {0}", ex.ToString());

                return;
            }
            string outputPath = Path.Combine(Program.configuration.Workspace, "WordResult.txt");
            FileStream resultFile = new FileStream(outputPath, FileMode.Create, FileAccess.Write);
            StreamWriter resultWriter = new StreamWriter(resultFile);

            FileInfo[] resultList = sources.GetFiles();
            foreach (FileInfo result in resultList)
            {
                SeqReader seqReader = null;

                try
                {
                    seqReader = new SeqReader(result.FullName, typeof(string), typeof(int));
                }
                catch (SequenceFileException ex)
                {
                    Console.WriteLine(ex.ToString());
                    return;
                }
                

                while (seqReader.HaxNext())
                {
                    Object key = seqReader.NextKey();
                    Object value = seqReader.NextValue();

                    //Console.WriteLine("{0}\t{1}", key, value);
                    resultWriter.WriteLine("{0}\t{1}", key, value);
                }

                seqReader.Close();
            }

            resultWriter.Close();
            resultFile.Close();

            Console.WriteLine("Please open {0} to see the result!", outputPath);

            //clear the output directory
            sources.Delete(true);

            Program.StartNotePad(outputPath);
        }
        /// <summary>
        /// Starts the Notepad application and instructs it to open the
        /// the file pointed by the parameter name.
        /// </summary>
        /// <param name="name">file name to open</param>
        public static void StartNotePad(string name)
        {
            Process notepad;
            try
            {
                notepad = Process.Start("notepad", name);
            }
            catch (Exception ex) 
            {
                Console.WriteLine("Error - Cannot Open Notepad!");
                IOUtil.WriteException(Console.Out, 0, ex); 
            }
        }

    }
}