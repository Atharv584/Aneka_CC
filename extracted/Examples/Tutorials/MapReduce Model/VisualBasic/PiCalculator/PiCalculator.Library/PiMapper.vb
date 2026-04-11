Imports Aneka.MapReduce


Namespace Aneka.Samples.MapReduce.PiCalculator

    ''' <summary>
    ''' Class <i><b>PiMapper</b></i>. Mapper implementation for the PiCalculator
    ''' application. The Map method generates the random number between
    ''' 0.0 and 1.0. If the generated values locates inside the circle they
    ''' are emitted to the output file.
    ''' </summary>
    Public Class PiMapper
        Inherits Mapper(Of Long, Long)

        ''' <summary>
        ''' Number of elements outside the circle.
        ''' </summary>
        Private numInside As Long
        ''' <summary>
        ''' Number of elements outside the circle.
        ''' </summary>
        Private numOutside As Long
        ''' <summary>
        ''' Random number generator.
        ''' </summary>
        Private random As Random

        ''' <summary>
        ''' Initializes the fields of the class.
        ''' </summary>
        Public Sub New()
            Me.random = New Random
            Me.numInside = 0
            Me.numOutside = 0
        End Sub

        ''' <summary>
        ''' Reads the input and splits into words. For each of the words found
        ''' emits the word as a key with a vaue of 1.
        ''' </summary>
        ''' <param name="input">map input</param>
        Protected Overrides Sub Map(ByVal input As IMapInput(Of Long, Long))
            Dim nSample As Long = input.Key
            Dim idx As Long = 0
            Do While (idx < nSample)
                Dim x As Double = Me.random.NextDouble
                Dim y As Double = Me.random.NextDouble
                Dim d As Double = (((x - 0.5) * (x - 0.5)) + ((y - 0.5) * (y - 0.5)))
                If (d > 0.25) Then
                    Me.numOutside = (Me.numOutside + 1)
                Else
                    Me.numInside = (Me.numInside + 1)
                End If
                idx = (idx + 1)
            Loop
            MyBase.Emit(CLng(0), Me.numInside)
        End Sub

    End Class
End Namespace