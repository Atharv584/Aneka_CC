Imports Aneka.MapReduce

Namespace Aneka.Samples.MapReduce.PiCalculator

    ''' <summary>
    ''' Class <i><b>PiReducer</b></i>. Reducer implementation for the WordCounter
    ''' application. The Reduce method iterates all over values of the enumerator
    ''' and sums the values before emitting the sum to the output file.
    ''' </summary>
    Public Class PiReducer
        Inherits Reducer(Of Long, Long)


        ''' <summary>
        ''' Iterates all over the values of the enumerator and sums up
        ''' all the values before emitting the sum to the output file.
        ''' </summary>
        ''' <param name="input">map input</param>
        Protected Overrides Sub Reduce(ByVal input As IReduceInputEnumerator(Of Long))
            Dim numInside As Long = 0
            Do While input.MoveNext
                numInside = (numInside + input.Current)
            Loop
            MyBase.Emit(numInside)
        End Sub


    End Class

End Namespace