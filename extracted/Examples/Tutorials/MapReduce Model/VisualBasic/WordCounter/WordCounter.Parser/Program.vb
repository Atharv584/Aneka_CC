Imports System.Text
Imports System.IO
Imports Aneka.MapReduce.IO

Namespace Aneka.Samples.MapReduce.WordCounter

    ''' <summary>
    ''' Class <b><i>ResultParser</i></b>. This class opens the output files
    ''' produced by the <i>WordCounter</i> sample and writes them to the 
    ''' console in human readable form: <i>key</i> <i>value</i>.
    ''' </summary>
    Class ResultParser
        ''' <summary>
        ''' Shows simple usage information.
        ''' </summary>
        Private Shared Sub Usage()
            Console.WriteLine("ResultParser.exe WordCount_Result")
        End Sub
        ''' <summary>
        ''' Parses the arguments passed through the command line
        ''' and writes the content of the file passed as input
        ''' to the console.
        ''' </summary>
        ''' <param name="args">An array of <see langword="string"/> arguments
        ''' representing the parameters passed to the program from the
        ''' command line.</param>
        Public Shared Sub Main(ByVal args As String())
            If (args.Length < 1) Then
                ResultParser.Usage()
            Else
                Dim input As String = args(0)
                If Not File.Exists(input) Then
                    Console.WriteLine("Result File {0} does exist!")
                    ResultParser.Usage()
                Else
                    Dim seqReader As SeqReader = Nothing
                    Try
                        seqReader = New SeqReader(input, GetType(String), GetType(Integer))
                    Catch ex As SequenceFileException
                        Console.WriteLine("Result File {0} is not a MapReduce file!", input)
                        Console.WriteLine(ex.ToString)
                        Return
                    End Try
                    Try
                        Do While seqReader.HaxNext
                            Dim key As Object = seqReader.NextKey
                            Dim value As Object = seqReader.NextValue
                            Console.WriteLine("{0}" & ChrW(9) & "{1}", key, value)
                        Loop
                    Catch ex As Exception
                        Console.WriteLine("Result File {0} is not a MapReduce file!", input)
                        Console.WriteLine(ex.ToString)
                    End Try
                    seqReader.Close()
                End If
            End If

        End Sub

    End Class

End Namespace
