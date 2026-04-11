Imports System.IO

Imports Aneka
Imports Aneka.Entity
Imports Aneka.MapReduce
Imports Aneka.MapReduce.IO


Namespace Aneka.Samples.MapReduce.WordCounter


    ''' <summary>
    ''' Class Program. Main application driver of the WordCounter application.
    ''' </summary>
    Public Class Program

        ''' <summary>
        ''' Reference to the configuration object.
        ''' </summary>
        Private Shared configuration As Configuration = Nothing
        ''' <summary>
        ''' Location of the configuration file.
        ''' </summary>
        Private Shared configurationFileLocation As String = "conf.xml"

        ''' <summary>
        ''' Processes the arguments given to the application and according
        ''' to the parameters read runs the application or shows the help.
        ''' </summary>
        ''' <param name="args">program arguments</param>
        Public Shared Sub Main(ByVal args As String())
            Try
                Logger.Start()
                Program.ProcessArgs(args)
                Program.SetupWorkspace()

                Dim app As New MapReduceApplication(Of Aneka.Samples.MapReduce.WordCounter.WordCountMapper, Aneka.Samples.MapReduce.WordCounter.WordCountReducer)("WordCounter", Program.configuration)
                app.InvokeAndWait(New EventHandler(Of ApplicationEventArgs)(AddressOf Program.OnApplicationFinished))
            Catch ex As Exception
                Program.Usage()

                Console.WriteLine("Unhandled exception: ")
                Console.WriteLine(" Message: {0}", ex.Message)
                Console.WriteLine(" Type: {0}", ex.GetType().FullName)
                Console.WriteLine(" Source: {0}", ex.StackTrace)
                Console.WriteLine(" StackTrace:")
                Console.WriteLine("  {0}", ex.StackTrace)
                Console.WriteLine("Application terminated unexpectedly.")

                Dim path As String = Util.GetProjectDir("WordCounter", True)
                path = System.IO.Path.Combine(path, IOUtil.GetErrorLogFileName())
                IOUtil.DumpErrorReport(path, ex, "Aneka WordCounter Demo - Error log")

                Console.WriteLine("Error log saved to: {0}", path)
            Finally
                Logger.Stop()
            End Try
        End Sub
        ''' <summary>
        ''' Initializes the workspace and copies the sample files.
        ''' </summary>
        Private Shared Sub SetupWorkSpace()
            Console.WriteLine(("Use " & Program.configurationFileLocation & ", to specify different configuration file, please use -c [config-file] option!"))
            Dim conf As Configuration = Configuration.GetConfiguration(Program.configurationFileLocation)
            If (String.IsNullOrEmpty(conf.Workspace)) Then
                conf.Workspace = Util.GetProjectDir("WordCounter", True)
            Else
                conf.Workspace = Util.ExpandVariables(conf.Workspace)
            End If
            Dim rootedPath As String = IIf(Path.IsPathRooted(conf.Workspace), conf.Workspace, Path.GetFullPath(conf.Workspace))
            If Directory.Exists(conf.Workspace) Then
                Directory.Delete(conf.Workspace, True)
            End If
            Directory.CreateDirectory(conf.Workspace)

            '' Copy the current sample files in the input directory
            '' of our application.
            Dim sourceDir As String = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Workspace")
            Dim files() As String = Directory.GetFiles(sourceDir, "*.mr")

            Dim source As String
            For Each source In files
                Dim target As String = Path.Combine(conf.Workspace, Path.GetFileName(source))
                File.Copy(source, target, True)
            Next
            Program.configuration = conf
        End Sub
        ''' <summary>
        ''' Hooks the ApplicationFinished events and Process the results
        ''' if the application has been successful.
        ''' </summary>
        ''' <param name="sender">event source</param>
        ''' <param name="e">event information</param>
        Private Shared Sub OnApplicationFinished(ByVal sender As Object, ByVal e As ApplicationEventArgs)
            If (Not e.Exception Is Nothing) Then
                Console.WriteLine(e.Exception.Message)
            Else
                Program.ParseResult()
            End If
            Console.WriteLine("Press enter to finish!")
            Console.ReadLine()
        End Sub
        ''' <summary>
        ''' Displays a simple informative message explaining the usage of the
        ''' application.
        ''' </summary>
        Private Shared Sub ParseResult()
            Dim sources As DirectoryInfo = Nothing
            Dim outputDir As String = Path.Combine(Program.configuration.Workspace, "output")
            Try
                sources = New DirectoryInfo(outputDir)
            Catch ex As Exception
                Console.WriteLine("Reason {0}", ex.ToString)
                Return
            End Try
            Dim outputPath As String = Path.Combine(Program.configuration.Workspace, "WordResult.txt")
            Dim resultFile As New FileStream(outputPath, FileMode.Create, FileAccess.Write)
            Dim resultWriter As New StreamWriter(resultFile)
            Dim resultList As FileInfo() = sources.GetFiles
            Dim result As FileInfo
            For Each result In resultList
                Dim seqReader As SeqReader = Nothing
                Try
                    seqReader = New SeqReader(result.FullName, GetType(String), GetType(Integer))
                Catch ex As SequenceFileException
                    Console.WriteLine(ex.ToString)
                    Return
                End Try
                Do While seqReader.HaxNext
                    Dim key As Object = seqReader.NextKey
                    Dim value As Object = seqReader.NextValue
                    resultWriter.WriteLine("{0}" & ChrW(9) & "{1}", key, value)
                Loop
                seqReader.Close()
            Next
            resultWriter.Close()
            resultFile.Close()
            Console.WriteLine("Please open {0} to see the result!", outputPath)
            sources.Delete(True)
            Program.StartNotePad(outputPath)
        End Sub
        ''' <summary>
        ''' Processes the arguments given to the application and according
        ''' to the parameters read runs the application or shows the help.
        ''' </summary>
        ''' <param name="args">program arguments</param>
        Private Shared Sub ProcessArgs(ByVal args As String())
            Dim i As Integer
            For i = 0 To args.Length - 1
                Dim arg As String = args(i)
                If ((Not arg Is Nothing) AndAlso (arg = "-c")) Then
                    i += 1
                    Program.configurationFileLocation = args(i)
                End If
            Next i
        End Sub
        ''' <summary>
        ''' Starts the Notepad application and instructs it to open the
        ''' the file pointed by the parameter name.
        ''' </summary>
        ''' <param name="name">file name to open</param>
        Public Shared Sub StartNotePad(ByVal name As String)
            Try
                Dim notepad As Process = Process.Start("notepad", name)
            Catch ex As Exception
                Console.WriteLine("Error - Cannot Open Notepad!")
                IOUtil.WriteException(Console.Out, 0, ex)
            End Try
        End Sub
        ''' <summary>
        ''' Parses the results obtained from the MapReduceApplication
        ''' and dumps the them into a single file where for each key
        ''' is put along with a value. Then starts the Notepad application
        ''' to show the content of this file.
        ''' </summary>
        Private Shared Sub Usage()
            Console.WriteLine("MapReduce.WordCounter v1.0: A word counter based on MapReduced and powered by Aneka")
            Console.WriteLine("Copyright @ 2010 Manjrasoft Pty.")
            Console.WriteLine()
            Console.WriteLine("usage: MapReduce.WordCounter -c configuration_file")
            Console.WriteLine("where: ")
            Console.WriteLine(" configuration_file : path to the configuration file.")
            Console.WriteLine()
        End Sub



    End Class

End Namespace
