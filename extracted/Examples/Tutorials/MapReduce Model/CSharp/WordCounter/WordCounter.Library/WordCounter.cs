using System;
using Aneka.MapReduce;

namespace Aneka.Examples.MapReduce.WordCounter
{
    /// <summary>
    /// Class WordCounterMapper. Mapper implementation for the WordCounter
    /// application. The Map method reads the source and splits it into
    /// words. For each of the words found the word is emitted to the
    /// output file with a value of 1.
    /// </summary>
    public class WordCountMapper : Mapper<string, string>
    {
        /// <summary>
        /// Checks whether the given character is a space or not.
        /// </summary>
        /// <param name="letter">test character</param>
        /// <returns>true if the character is a spece, false otherwise</returns>
        static bool IsSpace(char letter)
        {
            return !char.IsLetter(letter);
        }

        /// <summary>
        /// Reads the source and splits into words. For each of the words found
        /// emits the word as a key with a vaue of 1.
        /// </summary>
        /// <param name="source">map source</param>
        protected override void Map(IMapInput<string, string> input)
        {
            string value = input.Value;

            string[] words = value.Split(" \t\n\r\f\"\'|!-=()[]<>:{}.#".ToCharArray(), StringSplitOptions.RemoveEmptyEntries);

            foreach (string word in words)
            {
                Emit(word, 1);
            }
        }
    }

    /// <summary>
    /// Class WordCounterReducer. Reducer implementation for the WordCounter
    /// application. The Reduce method iterates all over values of the enumerator
    /// and sums the values before emitting the sum to the output file.
    /// </summary>
    public class WordCountReducer : Reducer<string, int>
    {
        /// <summary>
        /// Iterates all over the values of the enumerator and sums up
        /// all the values before emitting the sum to the output file.
        /// </summary>
        /// <param name="source">reduce source</param>
        protected override void Reduce(IReduceInputEnumerator<int> reduceInput)
        {
            int account = 0;

            while (reduceInput.MoveNext())
            {
                int value = reduceInput.Current;

                account += value;
            }
            Emit(account);
        }
    }
}
