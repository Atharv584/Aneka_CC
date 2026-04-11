using System;
using System.Collections.Generic;
using System.Text;
using System.Drawing;
using System.IO;
using Aneka.Entity;
using Aneka.Threading;

namespace Aneka.Examples.ThreadDemo
{
    /// <summary>
    /// <para>
    /// Class <i><b>Program</b></i>. Virtualizes the execution of the 
    /// <see cref="T:Aneka.Examples.ThreadDemo.WarholFilter" /> by using
    /// the Grid Thread Programming Model.
    /// </para>
    /// <para>
    /// The class creates a <see cref="T:Aneka.Entity.AnekaApplication{W,M}"/>
    /// instance configured for the <i>Grid Thread Programming Model</i> and 
    /// provides a virtualization feature to the execution of the <see cref="T:Aneka.Examples.ThreadDemo.WarholFilter" />
    /// The application takes an image as input, creates four copies of it and 
    /// applies the filter on each image parallely, then it waits for the results
    /// and compose the four images into a one single image.
    /// </para>
    /// <para>
    /// The demo shows:
    /// <list type="bullet">
    /// <item>How to use the <see cref="T:Aneka.Examples.AnekaThread" /> APIs.</item>
    /// <item>How to set up the <see cref="T:Aneka.Entity.AnekaApplication{W,M}"/> 
    /// instance for the Grid Thread Programming Model.</item>
    /// <item>How to manage the execution of the <see cref="T:Aneka.Entity.AnekaApplication{W,M}" /> instance.</item>
    /// <item>How to handle events and Process results (<see cref="T:Aneka.Entity.AnekaApplication{W,M}.ApplicationFinished"/>. </item>
    /// </list>
    /// </para>
    /// </summary>
    class Program
    {

        /// <summary>
        /// Main application entry point. Parses the <paramref name="args"/> array and
        /// starts the <see cref="T:Aneka.Examples.ThreadDemo.WarholApplication" /> to
        /// perform the filtering.
        /// </summary>
        /// <param name="args">A <see cref="T:System.Array" /> of <see langword="string" /> 
        /// containing the command line parameters of the application.</param>
        static void Main(string[] args)
        {
            try
            {
                // [CV] NOTE: Start the logger...
                //
             Logger.Start();

                if (args.Length >= 1)
                {
                    string inputFile = args[0];
                    string outputFile = (args.Length > 1 ? args[1] : null);
                    string confFile = null;
                    if (File.Exists(inputFile) == false)
                    {
                        Console.WriteLine("warholizer: [Error] input file [{0}] not found. EXIT", inputFile);
                        Console.WriteLine("usage: warholizer : input-file output-file [conf-file]");
                        return;
                    }
                    else
                    {
                        // the infput file exists...
                        // now we check for the configuration file.
                        if (args.Length == 3)
                        {
                            confFile = args[2];
                            if (File.Exists(confFile) == false)
                            {
                                Console.WriteLine("warholizer: [Error] configuration file [{0}] not found. EXIT", inputFile);
                                Console.WriteLine("usage: warholizer : input-file output-file [conf-file]");
                                return;
                            }
                        }

                        // now we check for the out file to simply issue
                        // a warning if the file exists...

                        if (File.Exists(outputFile) == true)
                        {
                            Console.WriteLine("warholizer: [WARNING] output file [{0}] already exists and it will be overwritten.", outputFile);
                        }
                    }

                    // ok at this point we have the following conditions
                    // 1. inputPath exists
                    // 2. confFile exists
                    // we can start the application..

                    WarholApplication app = new WarholApplication();
                    app.InputPath = inputFile;
                    app.OutputPath = outputFile;
                    app.ConfigPath = confFile;
                    try
                    {
                        app.Run();
                    }
                    catch (Exception ex)
                    {
                        Console.WriteLine("warholizer: [Error] exception:");
                        Console.WriteLine("\tMessage: " + ex.Message);
                        Console.WriteLine("\tStacktrace: " + ex.StackTrace);
                        Console.WriteLine("EXIT");

                        string path = Util.GetProjectDir("Warhol", true);
                        path = System.IO.Path.Combine(path, IOUtil.GetErrorLogFileName());
                        IOUtil.DumpErrorReport(path, ex, "Aneka Thread Demo - Error log");

                        Console.WriteLine("Error log saved to: {0}", path);
                    }
                }
                else
                {
                    Program.ShowHelp();
                }
            }
            finally 
            { 
                // [CV] NOTE: all the threads gone... let's stop the logger.
                //

                Logger.Stop();
            }
        }
        /// <summary>
        /// Displays to the console a simple help screen for using
        /// the application.
        /// </summary>
        private static void ShowHelp() 
        {
            Console.WriteLine("warholizer v1.0: Virtualized Warhol Effect powered by Aneka");
            Console.WriteLine("Copyright @ 2008 Manjrasoft Pty.");
            Console.WriteLine();
            Console.WriteLine("usage: warholizer input_image_path output_image_path [conf_path]");
            Console.WriteLine("where: ");
            Console.WriteLine(" input_image_path : path to the input image.");
            Console.WriteLine(" output_image_path : path where to save the output image.");
            Console.WriteLine(" conf_path : path to the configuration file for connecting to Aneka.");
            Console.WriteLine();

        }
    }
}

