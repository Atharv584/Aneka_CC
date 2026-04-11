Imports PiCalculator.Library

Imports Aneka.MapReduce.IO
Imports Aneka.MapReduce
Imports Aneka
Imports Aneka.Entity
Imports Aneka.Security

Imports System.IO




Namespace Aneka.Samples.MapReduce.PiCalculator

    ''' <summary>
    ''' Class <i><b>Program</b></i>. Main application driver of the PiCalculator application.
    ''' </summary>
    Friend Class Program

        ''' <summary>
        ''' Reference to the configuration object.
        ''' </summary>
        Private Shared configuration As Configuration
        ''' <summary>
        ''' Location of the configuration file.
        ''' </summary>
        Private Shared configurationFileLocation As String
        ''' <summary>
        ''' Number of mapper to use.
        ''' </summary>
        Private Shared numberOfMaps As Long
        ''' <summary>
        ''' Number of samples to take.
        ''' </summary>
        Private Shared numberOfSamples As Long

        ''' <summary>
        ''' Initializes the static fields of the class.
        ''' </summary>
        Shared Sub New()

            Program.configuration = Nothing
            Program.configurationFileLocation = "conf.xml"
            Program.numberOfMaps = 1
            Program.numberOfSamples = 1

        End Sub

        ''' <summary>
        ''' Processes the arguments given to the application and according
        ''' to the parameters read runs the application or shows the help.
        ''' </summary>
        ''' <param name="args">program arguments</param>
        Public Shared Sub Main(ByVal args As String())
            Try
                Logger.Start()
                If (args.Length <> 6) Then
                    Program.Usage()
                Else
                    Program.ProcessArgs(args)
                    If (Program.numberOfSamples <= 0) Then
                        Console.WriteLine("Please specify Map task number!")
                        Program.Usage()
                    ElseIf (Program.numberOfMaps <= 0) Then
                        Console.WriteLine("Please specify sample number!")
                        Program.Usage()
                    Else
                        Dim configuration As Configuration = configuration.GetConfiguration(args(1))
                        If (String.IsNullOrEmpty(configuration.Workspace)) Then
                            configuration.Workspace = Util.GetProjectDir("PiCalculator", True)
                        Else
                            configuration.Workspace = Util.ExpandVariables(configuration.Workspace)
                        End If
                        Dim rootedPath As String = IIf(Path.IsPathRooted(configuration.Workspace), configuration.Workspace, Path.GetFullPath(configuration.Workspace))
                        IOUtil.CreateDirectory(rootedPath, False)
                        Dim idx As Integer
                        For idx = 0 To Program.numberOfMaps - 1
                            Dim writer As New SeqWriter(Path.Combine(rootedPath, ("input-" & idx)))
                            writer.Append(Program.numberOfSamples, CLng(0))
                            writer.Close()
                        Next idx
                        Dim application As New MapReduceApplication(Of PiMapper, PiReducer)(configuration)
                        Console.WriteLine("Application is running")
                        application.InvokeAndWait(New EventHandler(Of ApplicationEventArgs)(AddressOf Program.OnApplicationFinished))

                        For idx = 0 To Program.numberOfMaps - 1
                            Dim input As String = Path.Combine(rootedPath, ("input-" & idx))
                            File.Delete(input)
                        Next idx

                        Directory.Delete(Path.Combine(rootedPath, "output"), True)

                    End If
                End If
            Catch ex As Exception

                Console.WriteLine("Unhandled exception: ")
                Console.WriteLine(" Message: {0}", ex.Message)
                Console.WriteLine(" Type: {0}", ex.GetType().FullName)
                Console.WriteLine(" Source: {0}", ex.StackTrace)
                Console.WriteLine(" StackTrace:")
                Console.WriteLine("  {0}", ex.StackTrace)
                Console.WriteLine("Application terminated unexpectedly.")

                Dim path As String = Util.GetProjectDir("PiCalculator", True)
                path = System.IO.Path.Combine(path, IOUtil.GetErrorLogFileName())
                IOUtil.DumpErrorReport(path, ex, "Aneka PiCalculator Demo - Error log")

                Console.WriteLine("Error log saved to: {0}", path)
            Finally
                Logger.Stop()
            End Try
        End Sub
        ''' <summary>
        ''' Hooks the ApplicationFinished events and Process the results
        ''' if the application has been successful.
        ''' </summary>
        ''' <param name="sender">event source</param>
        ''' <param name="finish">event information</param>
        Public Shared Sub OnApplicationFinished(ByVal sender As Object, ByVal finish As ApplicationEventArgs)

            If (Not finish.Exception Is Nothing) Then
                Console.WriteLine(finish.Exception.Message)
            Else
                Dim results As IList(Of String) = DirectCast(finish.Data, IList(Of String))
                If (results.Count > 0) Then
                    Dim result As String
                    For Each result In results

                        Dim reader As New SeqReader(result, GetType(Long), GetType(Long))
                        Dim numInside As Long = -1

                        If reader.HaxNext Then
                            numInside = CLng(reader.NextValue)
                        End If

                        reader.Close()

                        If (numInside > 0) Then
                            Dim estimate As Double = ((numInside * 4) / CDbl((Program.numberOfMaps * Program.numberOfSamples)))
                            Console.WriteLine("Pi: {0}", estimate)
                        Else
                            Console.WriteLine("Pi: <not found>")
                        End If

                    Next
                Else
                    Console.WriteLine("Unexpected error: cannot download output files.")
                End If
            End If

            Console.WriteLine("Press enter to finish!")
            Console.ReadLine()

        End Sub
        ''' <summary>
        ''' Processes the arguments given to the application and according
        ''' to the parameters read runs the application or shows the help.
        ''' </summary>
        ''' <param name="args">program arguments</param>
        Private Shared Sub ProcessArgs(ByVal args As String())
            Dim i As Integer
            For i = 0 To args.Length - 1
                Select Case args(i)
                    Case "-c"
                        i += 1
                        Program.configurationFileLocation = args(i)
                    Case "-n"
                        i += 1
                        Program.numberOfMaps = Integer.Parse(args(i))

                    Case "-s"
                        i += 1
                        Program.numberOfSamples = Long.Parse(args(i))

                End Select

            Next i


        End Sub
        ''' <summary>
        ''' Displays a simple informative message explaining the usage of the
        ''' application.
        ''' </summary>
        Private Shared Sub Usage()
            Console.WriteLine("MapReduce.PiCalculator v1.0: A Pi calculator based on MapReduced and powered by Aneka")
            Console.WriteLine("Copyright @ 2010 Manjrasoft Pty.")
            Console.WriteLine()
            Console.WriteLine("usage: MapReduce.PiCalculator -c configuration_file -n no_of_maps -s no_of_samples")
            Console.WriteLine("where: ")
            Console.WriteLine(" configuration_file : path to the configuration file.")
            Console.WriteLine(" no_of_maps : the number of map tasks.")
            Console.WriteLine(" no_of_samples : the number of samples.")
            Console.WriteLine()

        End Sub

    End Class

End Namespace
