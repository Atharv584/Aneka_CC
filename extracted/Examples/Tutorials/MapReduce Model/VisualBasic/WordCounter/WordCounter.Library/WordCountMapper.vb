Imports Aneka.MapReduce

Namespace Aneka.Samples.MapReduce.WordCounter
    ''' <summary>
    ''' Class WordCounterMapper. Mapper implementation for the WordCounter
    ''' application. The Map method reads the source and splits it into
    ''' words. For each of the words found the word is emitted to the
    ''' output file with a value of 1.
    ''' </summary>
    Public Class WordCountMapper
        Inherits Mapper(Of String, String)
        ''' <summary>
        ''' Checks whether the given character is a space or not.
        ''' </summary>
        ''' <param name="letter">test character</param>
        ''' <returns>true if the character is a spece, false otherwise</returns>
        Private Shared Function IsSpace(ByVal letter As Char) As Boolean

            Return Not Char.IsLetter(letter)
        End Function

        ''' <summary>
        ''' Reads the source and splits into words. For each of the words found
        ''' emits the word as a key with a vaue of 1.
        ''' </summary>
        ''' <param name="input">map source</param>
        Protected Overrides Sub Map(ByVal input As IMapInput(Of String, String))
            Dim stoppers(22) As Char
            stoppers(0) = " "
            stoppers(1) = ChrW(9)
            stoppers(2) = ChrW(10)
            stoppers(3) = ChrW(12)
            stoppers(4) = ChrW(13)
            stoppers(5) = "'"
            stoppers(6) = "|"
            stoppers(7) = "!"
            stoppers(8) = "-"
            stoppers(9) = "="
            stoppers(10) = "("
            stoppers(11) = ")"
            stoppers(12) = "["
            stoppers(13) = "]"
            stoppers(14) = "<"
            stoppers(15) = ">"
            stoppers(16) = ":"
            stoppers(17) = "{"
            stoppers(18) = "}"
            stoppers(19) = "."
            stoppers(20) = "#"
            stoppers(21) = """"

            Dim words As String() = input.Value.Split(stoppers, StringSplitOptions.RemoveEmptyEntries)
            Dim word As String
            For Each word In words
                MyBase.Emit(word, 1)
            Next
        End Sub

    End Class

End Namespace
