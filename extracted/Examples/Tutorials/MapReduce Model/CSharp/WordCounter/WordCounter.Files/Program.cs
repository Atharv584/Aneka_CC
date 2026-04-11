using System;
using System.Collections.Generic;
using System.Text;
using Aneka.MapReduce.IO;
using System.Runtime.Serialization.Formatters.Binary;
using System.IO;

namespace Aneka.Examples.MapReduce.WordCounter
{
    /// <summary>
    /// Class <b><i>Program</i></b>. Generates a collection of files that
    /// are suitable for the <i>MapReduce WordCounter</i> sample.
    /// </summary>
    class Program
    {
        /// <summary>
        /// an integer containing the number of files to create.
        /// </summary>
        private static int nFiles = 5;
        /// <summary>
        /// a long integer containing the average file size.
        /// </summary>
        private static long fileSize = 1024 * 1024; // 1 MB

        /// <summary>
        /// Main driver of the program. Parses the command line arguments 
        /// and triggers the creation of the files.
        /// </summary>
        /// <param name="args">An array of <see langword="string"/> representing the command line
        /// arguments passed to the program.</param>
        static void Main(string[] args)
        {
            bool bOk = Program.Parse(args);
            if (bOk == true)
            {
                for (int i = 0; i < Program.nFiles; i++) 
                {
                    Program.CreateFile(i, Program.fileSize);
                }
            }
            else 
            {
                Program.Usage();
            }
        }
        /// <summary>
        /// Creates a MapReduce compliant files for the <i>WordCounter</i> sample.
        /// </summary>
        /// <param name="fileNumber">An integer representing the number of the file to create.</param>
        /// <param name="fileSize">A long value limiting the size of the file.</param>
        private static void CreateFile(int fileNumber, long fileSize)
        {
            SeqWriter writer =  null;
            string fName = string.Format("WordCounter-{0}.mr", fileNumber);
            // version header bytes.
            long counter = 4;
            
            MemoryStream ms = new MemoryStream();
            BinaryFormatter bf = new BinaryFormatter();

            string[] keys = { "banana", 
                              "apple", 
                              "pear", 
                              "peach", 
                              "strawberry", 
                              "lemon", 
                              "blackberry" };


            try 
            {
                Random random = new Random();
                writer = new SeqWriter(fName, (int)Program.fileSize);

                while (counter < fileSize)
                {
                    // generate the key and the value
                    // we should use some dictionary
                    // so that we can easily create the 
                    // keys...
                    string key = keys[random.Next(keys.Length)];
                    
                    int max = Math.Max(1024, random.Next((int) fileSize / 1024));

                    StringBuilder sb = new StringBuilder();

                    for(int i = 0; i < max; i++) 
                    {
                        sb.AppendFormat("{0} ", key);
                    }

                    string value = sb.ToString();

                    writer.Append(key, value);
                    counter = writer.FileLength();
                }
            }
            catch (Exception ex) 
            {
                Console.WriteLine("Error: I/O error while creating: {0}.", fName);
            }
            finally 
            {
                if (writer != null)
                {
                    try 
                    {
                        writer.Close();
                    }
                    catch(Exception ex)
                    {
                        // [CV] NOTE: we do not need this.
                    }
                }
            }
        }
        /// <summary>
        /// Parses the <paramref name="options"/> in order to set the configuration parameters
        /// for the creation of the MapReduce input files.
        /// </summary>
        /// <param name="options">An array of <see langword="string"/> representing the command line
        /// arguments passed to the program.</param>
        /// <returns>A boolean value indicating whether the parameters have been parsed correctly.</returns>
        private static bool Parse(string[] options) 
        {
            if (options.Length == 0) 
            {
                return true;
            }
            if (options.Length % 2 != 0) 
            {
                return false;
            }
            for (int i = 0; i < options.Length; i++) 
            {
                string parameter = options[i];
                string value = options[i+1];
                try
                {
                    long val = long.Parse(value);
                    if (parameter == "-n")
                    {
                        Program.nFiles = (int) val;
                    }
                    else if (parameter == "-s")
                    {
                        Program.fileSize = val;
                    }
                    else 
                    {
                        Console.WriteLine("Error: {0} is an unknown parameter..", parameter);
                    }
                }
                catch (Exception ex) 
                {
                    Console.WriteLine("Error: [{0}={1}] parameter value not valid.", parameter, value);
                    return false;
                }
                i = i + 1;
            }

            return true;
        }
        /// <summary>
        /// Displays a simple usage help.
        /// </summary>
        private static void Usage() 
        {
            Console.WriteLine("Usage: WordCounter.Files -n <num-files> -s <file-size>");
            Console.WriteLine();

        }
    }
}
