using System;
using Aneka.MapReduce;

namespace Aneka.Examples.MapReduce.PiCalculator
{
    /// <summary>
    /// Class <i><b>PiMapper</b></i>. Mapper implementation for the PiCalculator
    /// application. The Map method generates the random number between
    /// 0.0 and 1.0. If the generated values locates inside the circle they
    /// are emitted to the output file.
    /// </summary>
    public class PiMapper : Mapper<long,long>
    {
        /// <summary>
        /// Random number generator.
        /// </summary>
        Random random = new Random();
        /// <summary>
        /// Number of elements inside the circle.
        /// </summary>
        long numInside = 0;
        /// <summary>
        /// Number of elements outside the circle.
        /// </summary>
        long numOutside = 0;

        /// <summary>
        /// Reads the input and splits into words. For each of the words found
        /// emits the word as a key with a vaue of 1.
        /// </summary>
        /// <param name="input">map input</param>
        protected override void Map(IMapInput<long,long> input)
        {
            long nSample = input.Key;

            for (long idx = 0; idx < nSample; idx++)
            {
                double x = random.NextDouble();
                double y = random.NextDouble();

                double d = (x - 0.5) * (x - 0.5) + (y - 0.5) * (y - 0.5);

                if (d > 0.25)
                {
                    numOutside++;
                }
                else
                {
                    numInside++;
                }
            }

            this.Emit((long)0, numInside);
        }
    }

    /// <summary>
    /// Class <i><b>PiReducer</b></i>. Reducer implementation for the WordCounter
    /// application. The Reduce method iterates all over values of the enumerator
    /// and sums the values before emitting the sum to the output file.
    /// </summary>
    public class PiReducer : Reducer<long,long>
    {
        /// <summary>
        /// Iterates all over the values of the enumerator and sums up
        /// all the values before emitting the sum to the output file.
        /// </summary>
        /// <param name="input">map input</param>
        protected override void Reduce(IReduceInputEnumerator<long> input)
        {
            long numInside = 0;
            while (input.MoveNext())
            {
                numInside += input.Current;
            }

            this.Emit(numInside);
        }
    }
}
