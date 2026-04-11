using System;
using System.IO;
using System.Collections.Generic;
using System.Text;

using Aneka.MapReduce.IO;

namespace Aneka.Examples.MapReduce.WordCounter
{
    /// <summary>
    /// Class <b><i>ResultParser</i></b>. This class opens the output files
    /// produced by the <i>WordCounter</i> sample and writes them to the 
    /// console in human readable form: <i>key</i> <i>value</i>.
    /// </summary>
    class ResultParser
    {
        /// <summary>
        /// Shows simple usage information.
        /// </summary>
        static void Usage()
        {
            Console.WriteLine("ResultParser.exe WordCount_Result");
        }
        /// <summary>
        /// Parses the arguments passed through the command line
        /// and writes the content of the file passed as input
        /// to the console.
        /// </summary>
        /// <param name="args">An array of <see langword="string"/> arguments
        /// representing the parameters passed to the program from the
        /// command line.</param>
        static void Main(string[] args)
        {
            if (args.Length < 1)
            {
                Usage();
                return;
            }

            string input = args[0];
            if (!File.Exists(input))
            {
                Console.WriteLine("Result File {0} does exist!");
                Usage();
                return;
            }

            SeqReader seqReader = null;

            try
            {
                seqReader = new SeqReader(input, typeof(string), typeof(int));
            }
            catch (SequenceFileException ex)
            {
                Console.WriteLine("Result File {0} is not a MapReduce file!", input);
                Console.WriteLine(ex.ToString());
                return;
            }


            try
            {
                while (seqReader.HaxNext())
                {
                    Object key = seqReader.NextKey();
                    Object value = seqReader.NextValue();

                    Console.WriteLine("{0}\t{1}", key, value);                    
                }
            }
            catch (Exception ex)
            {
                Console.WriteLine("Result File {0} is not a MapReduce file!", input);
                Console.WriteLine(ex.ToString());
            }

            seqReader.Close();
        }
    }
}
