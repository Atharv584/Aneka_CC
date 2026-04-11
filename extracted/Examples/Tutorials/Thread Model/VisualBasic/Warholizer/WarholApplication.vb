Imports System.IO
Imports System.Drawing
Imports System.Threading

Imports Aneka
Imports Aneka.Entity
Imports Aneka.Threading



Namespace Aneka.Samples.ThreadDemo

    ''' <summary>
    ''' <para>
    ''' Class <i><b>WarholApplication</b></i>. This class manages the execution
    ''' of the <see cref="T:Aneka.Examples.ThreadDemo.WarholFilter" /> on Aneka
    ''' and thus creating a stereo image of a given picture composed by 4 copies
    ''' of the same image on which the filter is applied with different settings.
    ''' </para>
    ''' <para>
    ''' In order to speed up the execution fo the filter the <see cref="T:Aneka.Examples.ThreadDemo.WarholApplication"/>
    ''' uses the support given Aneka for execution virtualization and parallelize
    ''' the execution of the four filters by using the <i>Grid Thread Programming Model</i>.
    ''' In particular it uses the following APIs:
    ''' - <see cref="T:Aneka.Threading.AnekaThread" /> for remotely execute the <see cref="T:Aneka.Examples.ThreadDemo.WarholFilter" />.
    ''' - <see cref="T:Aneka.Entity.AnekaApplication{W,M}"/> for managing the execution of the remote threads.
    ''' </para>
    ''' <para>
    ''' This class constitutes a very simple example on how to configure the 
    ''' <see cref="T:Aneka.Entity.AnekaApplication{W,M}"/> class for the <i>Thread
    ''' Programming Model</i> and how to use the basic <see cref="T:Aneka.Threading.AnekaThread" /> 
    ''' APIs.
    ''' </para>
    ''' </summary>
    Public Class WarholApplication

#Region "Public Methods"
        ''' <summary>
        ''' Creates an empty instance of <see cref="T:Aneka.Examples.ThreadDemo.WarholApplication" />.
        ''' </summary>
        Public Sub New()

        End Sub
        ''' <summary>
        ''' Performs the distributed filtering by creating
        ''' four <see cref="T:Aneka.Threading.AnekaThread" />
        ''' instances and waiting for their termination. Then
        ''' it composes the images back and saves the output.
        ''' </summary>
        ''' <exception cref="T:System.IO.FileNotFoundException"><paramref name="T:Aneka.Samples.ThreadDemo.WarholApplication.InputPath"/> does not exist.</exception>
        Public Sub Run()
            If Not File.Exists(Me._inputPath) Then
                Throw New FileNotFoundException("InputPath does not exist.", "InputPath")
            End If
            Try
                Me.Init()
                Dim source As New Bitmap(Me._inputPath)
                Me.StartExecution(source)
                Me.WaitForCompletion()
                Me.ComposeResult(source)
            Finally
                If ((Not Me._application Is Nothing) AndAlso Not Me._application.Finished) Then
                    Me._application.StopExecution()
                End If
            End Try
        End Sub
#End Region

#Region "Helper Methods"

        ''' <summary>
        ''' Loads the <see cref="T:Aneka.Entity.Configuration" /> and 
        ''' initializes the <see cref="T:Aneka.Entity.AnekaApplication{W,M}" /> 
        ''' instance.
        ''' </summary>
        Protected Sub Init()
            If String.IsNullOrEmpty(Me.ConfigPath) Then
                Me._configuration = Configuration.GetConfiguration
            Else
                Me._configuration = Configuration.GetConfiguration(Me.ConfigPath)
            End If
            Me._application = New AnekaApplication(Of AnekaThread, ThreadManager)(Me._configuration)
        End Sub
        ''' <summary>
        ''' <para>
        ''' Starts the execution of the <see cref="T:Aneka.Threading.AnekaThread" /> 
        ''' instances. 
        ''' </para>
        ''' <para>
        ''' This method createas a set of <see cref="T:Aneka.Examples.ThreadDemo.WarholFilter" />
        ''' instances and configure them with a <see cref="T:Aneka.Threading.AnekaThread" /> 
        ''' instance. All the threads are added to a local running queue and then the <see cref="T:Aneka.Threading.AnekaThread.Start" />
        ''' is invoked. The <see cref="T:Aneka.Examples.ThreadDemo.WarholFilter" /> are cnfigured with
        ''' the <see cref="T:System.Drawing.Bitmap" /> <paramref name="source"/> as input image.
        ''' </para>
        ''' </summary>
        ''' <param name="source"><see cref="T:System.Drawing.Bitmap" /> instance representing the input image of the filters.</param>
        Protected Sub StartExecution(ByVal source As Bitmap)

            Me._running = New List(Of AnekaThread)
            Dim filters As WarholFilter() = Me.CreateFilters(source)
            Dim filter As WarholFilter

            For Each filter In filters
                Dim thread As New AnekaThread(New ThreadStart(AddressOf filter.Apply), Me._application)
                thread.Start()
                Me._running.Add(thread)
            Next
        End Sub
        ''' <summary>
        ''' Collects the single images processed by the filters
        ''' and compose them into a single image by juxtapposing
        ''' the filters result.
        ''' </summary>
        ''' <param name="source">a <see cref="T:System.Drawing.Bitmap" /> representing the input image to the filter.</param>
        Protected Sub ComposeResult(ByVal source As Bitmap)

            Dim output As New Bitmap((source.Width * Me._repeatX), (source.Height * Me._repeatY), source.PixelFormat)
            Dim graphics As Graphics = graphics.FromImage(output)
            Dim row As Integer = 0
            Dim col As Integer = 0
            Dim filter As WarholFilter

            For Each filter In Me._done

                ' NOTE: uncomment the follwoing two lines if you want to have the single
                '       output of the files saved to disk.
                ' Dim fileName As String
                ' fileName = this.GetNewName(this.inputPath, String.Format("{0}.{1}",row,col));
                ' filter.Image.Save(fileName);
                graphics.DrawImage(filter.Image, CInt((row * source.Width)), CInt((col * source.Height)))

                row += 1
                If (row = Me._repeatX) Then
                    row = 0
                    col += 1
                End If
            Next

            graphics.Dispose()

            If String.IsNullOrEmpty(Me._outputPath) Then
                Me._outputPath = Me.GetNewName(Me.InputPath, "warhol")
            End If

            output.Save(Me.OutputPath)

        End Sub
        ''' <summary>
        ''' Waits that all the threads submitted to Aneka
        ''' successfully complete their execution. When this
        ''' method returns the list of running threads is empty
        ''' and the list of done threads is equal to the number
        ''' of submitted threads.
        ''' </summary>
        Protected Sub WaitForCompletion()

            Me._done = New List(Of WarholFilter)
            Dim bSomeToGo As Boolean = True

            Do While bSomeToGo
                Dim thread As AnekaThread

                Using tmp As IEnumerator(Of AnekaThread) = Me._running.GetEnumerator
                    Do While tmp.MoveNext
                        thread = tmp.Current
                        thread.Join()
                    Loop
                End Using

                Dim i As Integer
                For i = 0 To Me._running.Count - 1
                    thread = Me._running.Item(i)
                    If (thread.State = WorkUnitState.Completed) Then
                        Me._running.RemoveAt(i)
                        i -= 1
                        Dim filter As WarholFilter = DirectCast(thread.Target, WarholFilter)
                        Me._done.Add(filter)
                        ' We need to check this because the for loop
                        ' does not get aware that the stop condition
                        ' is reached...
                        If (Me._running.Count = 0) Then
                            Exit For
                        End If
                    Else
                        thread.Start()
                    End If
                Next i

                bSomeToGo = (Me._running.Count > 0)
            Loop
        End Sub
        ''' <summary>
        ''' Creates the filters that will be used to 
        ''' produce the images that will compose the
        ''' output image. This method also sets the
        ''' number of columns and rows that final
        ''' output image will be composed of.
        ''' </summary>
        ''' <param name="source">a <see cref="T:System.Drawing.Bitmap" /> representing the input image to the filter.</param>
        ''' <returns>A <see cref="T:System.Array" /> of <see cref="T:Aneka.Examples.ThreadDemo.WarholFilter" /> instances. </returns>
        Protected Overridable Function CreateFilters(ByVal source As Bitmap) As WarholFilter()

            Dim filters As WarholFilter() = New WarholFilter(3) {}

            Dim one As New WarholFilter
            one.Image = source
            one.Palette = WarholFilter.FuchsiaGreenWhite
            filters(0) = one

            Dim two As New WarholFilter
            two.Image = source
            two.Palette = WarholFilter.YellowGreenNavy
            filters(1) = two

            Dim three As New WarholFilter
            three.Image = source
            three.Palette = WarholFilter.FuchsiaOrangeBlue
            filters(2) = three

            Dim four As New WarholFilter
            four.Image = source
            four.Palette = WarholFilter.GreenOrangeGainsboro
            filters(3) = four

            Me._repeatX = 2
            Me._repeatY = 2

            Return filters
        End Function
        ''' <summary>
        ''' Creates a new name from the given file <paramref name="name"/> and
        ''' which includes the given <paramref name="suffix"/> before the file
        ''' extension.
        ''' </summary>
        ''' <param name="name">A <see langword="string" /> containing the source file name.</param>
        ''' <param name="suffix">A <see langword="string" /> containing the suffix to append to the file.</param>
        ''' <returns>A <see langword="string" /> containing the new name.</returns>
        Protected Function GetNewName(ByVal name As String, ByVal suffix As String) As String

            Dim pathTarget As String = Path.GetDirectoryName(name)
            Dim destName As String = String.Format("{0}_{1}.{2}", Path.GetFileNameWithoutExtension(name), suffix, Path.GetExtension(name))

            Return Path.Combine(pathTarget, destName)

        End Function
#End Region

#Region "Properties"
        ''' <summary>
        ''' Gets or sets the path to the file
        ''' containing the <see cref="T:Aneka.Entity.Configuration" />
        ''' object used to connect to Aneka.
        ''' </summary>
        ''' <remarks>
        ''' If the property is set to <see langword="null" /> or
        ''' <see cref="F:System.String.Empty" /> the default values
        ''' are used:
        ''' <list type="bullet">
        ''' <item><i>tcp://localhost:9090/Aneka</i> for the <see cref="P:Aneka.Entity.Configuration.SchedulerUri" />  property.</item>
        ''' <item><i>no authentication</i></item>
        ''' </list>
        ''' </remarks>
        Public Property ConfigPath() As String
            Get
                Return Me._configPath
            End Get
            Set(ByVal value As String)
                Me._configPath = value
            End Set
        End Property
        ''' <summary>
        ''' Gets or sets the path to the input image
        ''' file that will be processed by th filter.
        ''' </summary>
        Public Property InputPath() As String
            Get
                Return Me._inputPath
            End Get
            Set(ByVal value As String)
                If ((value Is Nothing) OrElse (value = String.Empty)) Then
                    Throw New ArgumentException("The InputPath cannot be null or empty!", "InputPath")
                End If
                Me._inputPath = value
            End Set
        End Property
        ''' <summary>
        ''' Gets or sets the name of the
        ''' output file (inclusive of the
        ''' path) where to save the filtered
        ''' image.
        ''' </summary>
        ''' <remarks>
        ''' If this value is <see langword="null" /> 
        ''' or <see cref="T:Aneka.String.Empty" /> the
        ''' file is saved into the same directory of
        ''' <see cref="T:Aneka.Examples.ThreadDemo.WarholApplication.InputPath" />
        ''' and the name is assigned by appending the ".warhol" suffix to the
        ''' original name before the extension.
        ''' </remarks>
        Public Property OutputPath() As String
            Get
                Return Me._outputPath
            End Get
            Set(ByVal value As String)
                Me._outputPath = value
            End Set
        End Property
#End Region

#Region "Fields"

        ''' <summary>
        ''' Reference to the <see cref="T:Aneka.Entity.AnekaApplication" /> instance
        ''' that will be used to submit the execution of the <see cref="T:Aneka.Threading.AnekaThread" />
        ''' instances used to execute the <see cref="T:Aneka.Examples.ThreadDemo.WahrolFilter" />.
        ''' </summary>
        Protected _application As AnekaApplication(Of AnekaThread, ThreadManager)
        ''' <summary>
        ''' Path to the configuration file.
        ''' </summary>
        Protected _configPath As String
        ''' <summary>
        ''' An instance of <see cref="T:Aneka.Entity.Configuration"/> containing the parameter settings
        ''' for customizing the execution of the application.
        ''' </summary>
        Protected _configuration As Configuration
        ''' <summary>
        ''' Path to the input file.
        ''' </summary>
        Protected _inputPath As String
        ''' <summary>
        ''' Save path for the filtered image.
        ''' </summary>
        Protected _outputPath As String
        ''' <summary>
        ''' Number of copies of the image that compose
        ''' one single row of the output image.
        ''' </summary>
        Protected _repeatX As Integer
        ''' <summary>
        ''' Number of copies of the image that compose
        ''' one single column of the output image.
        ''' </summary>
        Protected _repeatY As Integer
        ''' <summary>
        ''' List of the filters that have completed the
        ''' execution.
        ''' </summary>
        Protected _done As IList(Of WarholFilter)
        ''' <summary>
        ''' List of <see cref="T:Aneka.Threading.AnekaThread" /> instances
        ''' that are currently running.
        ''' </summary>
        Protected _running As IList(Of AnekaThread)
#End Region

    End Class

End Namespace
