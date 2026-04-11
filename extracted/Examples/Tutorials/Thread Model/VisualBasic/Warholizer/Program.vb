Imports Aneka
Imports System.IO

Namespace Aneka.Samples.ThreadDemo
    ''' <summary>
    ''' <para>
    ''' Class <i><b>Program</b></i>. Virtualizes the execution of the 
    ''' <see cref="T:Aneka.Examples.ThreadDemo.WarholFilter" /> by using
    ''' the Grid Thread Programming Model.
    ''' </para>
    ''' <para>
    ''' The class creates a <see cref="T:Aneka.Entity.AnekaApplication{W,M}"/>
    ''' instance configured for the <i>Grid Thread Programming Model</i> and 
    ''' provides a virtualization feature to the execution of the <see cref="T:Aneka.Examples.ThreadDemo.WarholFilter" />
    ''' The application takes an image as input, creates four copies of it and 
    ''' applies the filter on each image parallely, then it waits for the results
    ''' and compose the four images into a one single image.
    ''' </para>
    ''' <para>
    ''' The demo shows:
    ''' <list type="bullet">
    ''' <item>How to use the <see cref="T:Aneka.Examples.AnekaThread" /> APIs.</item>
    ''' <item>How to set up the <see cref="T:Aneka.Entity.AnekaApplication{W,M}"/> 
    ''' instance for the Grid Thread Programming Model.</item>
    ''' <item>How to manage the execution of the <see cref="T:Aneka.Entity.AnekaApplication{W,M}" /> instance.</item>
    ''' <item>How to handle events and Process results (<see cref="T:Aneka.Entity.AnekaApplication{W,M}.ApplicationFinished"/>. </item>
    ''' </list>
    ''' </para>
    ''' </summary>
    Class Program
        ''' <summary>
        ''' Main application entry point. Parses the <paramref name="args"/> array and
        ''' starts the <see cref="T:Aneka.Examples.ThreadDemo.WarholApplication" /> to
        ''' perform the filtering.
        ''' </summary>
        ''' <param name="args">A <see cref="T:System.Array" /> of <see langword="string" /> 
        ''' containing the command line parameters of the application.</param>
        Public Shared Sub Main(ByVal args As String())
            Try
                Logger.Start()
                If (args.Length >= 1) Then

                    Dim inputFile As String = args(0)

                    Dim outputFile As String
                    If (args.Length > 1) Then
                        outputFile = args(1)
                    Else
                        outputFile = Nothing
                    End If

                    Dim confFile As String = Nothing
                    If Not File.Exists(inputFile) Then
                        Console.WriteLine("warholizer: [Error] input file [{0}] not found. EXIT", inputFile)
                        Console.WriteLine("usage: warholizer : input-file output-file [conf-file]")
                    Else
                        If (args.Length = 3) Then
                            confFile = args(2)
                            If Not File.Exists(confFile) Then
                                Console.WriteLine("warholizer: [Error] configuration file [{0}] not found. EXIT", inputFile)
                                Console.WriteLine("usage: warholizer : input-file output-file [conf-file]")
                                Return
                            End If
                        End If
                        If File.Exists(outputFile) Then
                            Console.WriteLine("warholizer: [WARNING] output file [{0}] already exists and it will be overwritten.", outputFile)
                        End If
                        Dim app As New WarholApplication
                        app.InputPath = inputFile
                        app.OutputPath = outputFile
                        app.ConfigPath = confFile
                        Try
                            app.Run()
                        Catch ex As Exception
                            Console.WriteLine("warholizer: [Error] exception:")
                            Console.WriteLine((ChrW(9) & "Message: " & ex.Message))
                            Console.WriteLine((ChrW(9) & "Stacktrace: " & ex.StackTrace))
                            Console.WriteLine("EXIT")

                            Dim path As String
                            path = Util.GetProjectDir("Warhol", True)
                            path = System.IO.Path.Combine(path, IOUtil.GetErrorLogFileName())
                            IOUtil.DumpErrorReport(path, ex, "Aneka Thread Demo - Error log")

                            Console.WriteLine("Error log saved to: {0}", path)
                        End Try
                    End If
                Else
                    Program.ShowHelp()
                End If
            Finally
                Logger.Stop()
            End Try
        End Sub
        ''' <summary>
        ''' Displays to the console a simple help screen for using
        ''' the application.
        ''' </summary>
        Private Shared Sub ShowHelp()
            Console.WriteLine("warholizer v1.0: Virtualized Warhol Effect powered by Aneka")
            Console.WriteLine("Copyright @ 2008 Manjrasoft Pty.")
            Console.WriteLine()
            Console.WriteLine("usage: warholizer input_image_path output_image_path [conf_path]")
            Console.WriteLine("where: ")
            Console.WriteLine(" input_image_path : path to the input image.")
            Console.WriteLine(" output_image_path : path where to save the output image.")
            Console.WriteLine(" conf_path : path to the configuration file for connecting to Aneka.")
            Console.WriteLine()
        End Sub



    End Class

End Namespace