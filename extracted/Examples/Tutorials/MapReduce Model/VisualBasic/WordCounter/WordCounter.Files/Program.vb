Imports System
Imports System.Collections.Generic
Imports System.Text
Imports Aneka.MapReduce.IO
Imports System.Runtime.Serialization.Formatters.Binary
Imports System.IO


Namespace Aneka.Examples.MapReduce.WordCounter

    ''' <summary>
    ''' Class <b><i>Program</i></b>. Generates a collection of files that
    ''' are suitable for the <i>MapReduce WordCounter</i> sample.
    ''' </summary>
    Public Class Program

        ''' <summary>
        ''' an integer containing the number of files to create.
        ''' </summary>
        Private Shared nFiles As Integer = 5
        ''' <summary>
        ''' a long integer containing the average file size.
        ''' </summary>
        Private Shared fileSize As Long = 1024 * 1024 ' 1 MB

        ''' <summary>
        ''' Main driver of the program. Parses the command line arguments 
        ''' and triggers the creation of the files.
        ''' </summary>
        ''' <param name="args">An array of <see langword="string"/> representing the command line
        ''' arguments passed to the program.</param>
        Public Shared Sub Main(ByVal args As String())

            Dim bOk As Boolean = Program.Parse(args)
            If (bOk = True) Then

                Dim i As Integer
                For i = 0 To Program.nFiles - 1
                    Program.CreateFile(i, Program.fileSize)
                Next i

            Else
                Program.Usage()
            End If

        End Sub
        ''' <summary>
        ''' Creates a MapReduce compliant files for the <i>WordCounter</i> sample.
        ''' </summary>
        ''' <param name="fileNumber">An integer representing the number of the file to create.</param>
        ''' <param name="fileSize">A long value limiting the size of the file.</param>
        Public Shared Sub CreateFile(ByVal fileNumber As Integer, ByVal fileSize As Long)

            Dim writer As SeqWriter = Nothing
            Dim fName As String = String.Format("WordCounter-{0}.mr", fileNumber)
            ' version header bytes.
            Dim counter As Long = 4

            Dim ms As MemoryStream = New MemoryStream()
            Dim bf As BinaryFormatter = New BinaryFormatter()

            Dim keys As String() = {"banana", "apple", "pear", "peach", "strawberry", "lemon", "blackberry"}


            Try

                Dim random As Random = New Random()
                writer = New SeqWriter(fName, Program.fileSize)
                While (counter < fileSize)

                    ' generate the key and the value
                    ' we should use some dictionary
                    ' so that we can easily create the 
                    ' keys...
                    Dim key As String = keys(random.Next(keys.Length))

                    Dim max As Integer = Math.Max(1024, random.Next(CType(fileSize, Integer) / 1024))

                    Dim sb As StringBuilder = New StringBuilder()

                    Dim i As Integer
                    For i = 0 To max - 1

                        sb.AppendFormat("{0} ", key)
                    Next i

                    Dim value As String = sb.ToString()
                    writer.Append(key, value)
                    counter = writer.FileLength()
                End While

            Catch ex As Exception

                Console.WriteLine("Error: I/O error while creating: {0}.", fName)

            Finally

                If (writer IsNot Nothing) Then

                    Try

                        writer.Close()

                    Catch ex As Exception
                        '' [CV] NOTE: we do not need this.
                    End Try
                End If

            End Try
        End Sub
        ''' <summary>
        ''' Parses the <paramref name="options"/> in order to set the configuration parameters
        ''' for the creation of the MapReduce input files.
        ''' </summary>
        ''' <param name="options">An array of <see langword="string"/> representing the command line
        ''' arguments passed to the program.</param>
        ''' <returns>A boolean value indicating whether the parameters have been parsed correctly.</returns>
        Private Shared Function Parse(ByVal options As String()) As Boolean

            If (options.Length = 0) Then
                Return True
            End If

            If (options.Length Mod 2 <> 0) Then

                Return False
            End If

            Dim i As Integer

            For i = 0 To options.Length - 1

                Dim parameter As String = options(i)
                Dim value As String = options(i + 1)
                Try

                    Dim val As Long = Long.Parse(value)
                    If (parameter = "-n") Then

                        Program.nFiles = CType(val, Integer)

                    ElseIf (parameter = "-s") Then

                        Program.fileSize = val

                    Else
                        Console.WriteLine("Error: {0} is an unknown parameter..", parameter)
                    End If

                Catch ex As Exception

                    Console.WriteLine("Error: [{0}={1}] parameter value not valid.", parameter, value)
                    Return False
                End Try
                i = i + 1
            Next i

            Return True
        End Function
        ''' <summary>
        ''' Displays a simple usage help.
        ''' </summary>
        Private Shared Sub Usage()

            Console.WriteLine("Usage: WordCounter.Files -n <num-files> -s <file-size>")
            Console.WriteLine()

        End Sub
    End Class

End Namespace