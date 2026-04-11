Imports System.Drawing

Namespace Aneka.Samples.ThreadDemo
    ''' <summary>
    ''' <para>
    ''' Class <i><b>WarholThread</b></i>. Applies the Warhol effect on a given <see cref="T:System.Drawing.Bitmap">.
    ''' </para>
    ''' <para>
    ''' The Warhol effect is an image filter that when applied to an image produces a simplified version
    ''' of the image with a reducet color set. What characterizes this filter is its resemblance to the 
    ''' to the paintings of Andy Warhol, who invented this technique. Warhol paintings are characterized 
    ''' by a stereographic copy of a given painting. This painting is represented with different color 
    ''' sets for each stereographic copy and the color space has been reduced from the original. All these
    ''' paintings are then put all together one near the other one in the final painting.
    ''' </para>
    ''' <para>
    ''' This class allows to reduce the color space of <see cref="P:Aneka.Examples.ThreadDemo.WarholFilter.Image" />
    ''' and remaps the colors of the image according to the given <see cref="P:Aneka.Examples.ThreadDemo.WarholFilter.Palette" />.
    ''' The resulting image is then stored in the <see cref="P:Aneka.Examples.ThreadDemo.Image" /> property.
    ''' </para>
    ''' </summary>
    <Serializable()> _
    Public Class WarholFilter
        ''' <summary>
        ''' Initializes the static fields of the class.
        ''' </summary>
        Shared Sub New()
            Dim tmp As Color() = New Color() {Color.Yellow, Color.DarkGreen, Color.Navy}
            WarholFilter.YellowGreenNavy = tmp
            tmp = New Color() {Color.Fuchsia, Color.Orange, Color.DarkBlue}
            WarholFilter.FuchsiaOrangeBlue = tmp
            tmp = New Color() {Color.Green, Color.Orange, Color.Gainsboro}
            WarholFilter.GreenOrangeGainsboro = tmp
            tmp = New Color() {Color.Fuchsia, Color.DarkOliveGreen, Color.WhiteSmoke}
            WarholFilter.FuchsiaGreenWhite = tmp
        End Sub
        ''' <summary>
        ''' Applies the filter and processes the image instance referenced by <see cref="P:Aneka.Samples.ThreadDemo.WarholEffet.Image" />
        ''' by remapping the color values according to <see cref="P:Aneka.Examples.ThreadDemo.WarholEffect.Palette" />.
        ''' </summary>
        ''' <exception cref="T:System.ArgumentNullException" ><see cref="P:Aneka.Examples.ThreadDemo.WahrolFilter.Image"/> is <see langword="null"/>.</exception>
        ''' <exception cref="T:System.ArgumentException" ><see cref="P:Aneka.Examples.ThreadDemo.WahrolFilter.Palette"/> is <see langword="null"/> or empty.</exception>
        Public Sub Apply()
            If (Me._image Is Nothing) Then
                Throw New ArgumentNullException("Cannot apply the filter to a null image.", "Image")
            End If
            If ((Me._palette Is Nothing) OrElse (Me._palette.Length = 0)) Then
                Throw New ArgumentException("The selected palette is null or empty.", "Palette")
            End If
            Me._image = Me.Filter(Me.Image, Me._palette)
        End Sub

#Region "Helper Methods"
        ''' <summary>
        ''' Applies the Warhol filter to <paramref name="source"/> by using
        ''' the color space identified by <paramref name="palette"/>.
        ''' </summary>
        ''' <param name="source">A <see cref="T:System.Drawing.Bitmap" /> instance that will be filtered.</param>
        ''' <param name="thePalette">An <see cref="t:System.Array" /> of <see cref="T:System.Drawing.Color" /> valued defining the palette to apply.</param>
        ''' <returns>Filtered <see cref="T:System.Drawing.Bitmap" /> representing the filtered image.</returns>
        Private Function Filter(ByVal source As Bitmap, ByVal thePalette As Color()) As Bitmap
            Dim i As Integer
            Dim x As Integer
            Dim y As Integer
            Dim b As Single
            ' reorder the palette first..
            Dim luminance As Color() = New Color(thePalette.Length - 1) {}

            For i = 0 To thePalette.Length - 1
                luminance(i) = thePalette(i)
            Next i
            i = 1
            Do While (i < thePalette.Length)
                Dim j As Integer
                For j = 0 To i - 1
                    If (luminance(j).GetBrightness > luminance(i).GetBrightness) Then
                        Dim swapColor As Color = luminance(j)
                        luminance(j) = luminance(i)
                        luminance(i) = swapColor
                    End If
                Next j
                i += 1
            Loop

            ' now we have to pick up the colors
            ' and according to their luminosity
            ' putting them into classes...
            ' the point is that we want the colors
            ' equally distributed to the luminance 
            ' palette... so we have to identify the
            ' color range of the image and equally divide
            ' into four classes
            Dim max As Single = 0.0!
            Dim min As Single = 1.0!
            Dim mid As Single = 0.0!
            Dim target As New Bitmap(source.Width, source.Height, source.PixelFormat)
            For x = 0 To source.Width - 1
                y = 0
                Do While (y < source.Height)
                    b = source.GetPixel(x, y).GetBrightness
                    If (b < min) Then
                        min = b
                    End If
                    If (b > max) Then
                        max = b
                    End If
                    mid = (mid + b)
                    y += 1
                Loop
            Next x

            ' now we can compute the range
            ' of colors...
            Dim delta As Single = (max - (min / CSng(luminance.Length)))
            mid = (mid / CSng((source.Width * source.Height)))

            ' we want to center the value of mid
            ' into the scale in order to do this
            ' we simply change the values of the
            ' average brightness in the avg array
            Dim brightness As Single() = New Single(luminance.Length - 1) {}

            ' we fix the top and bottom values
            Me.Rescale(brightness.Length, 0, mid, min, max, brightness)
            brightness((brightness.Length - 1)) = max
            For x = 0 To source.Width - 1
                For y = 0 To source.Height - 1
                    b = source.GetPixel(x, y).GetBrightness
                    For i = 0 To brightness.Length - 1
                        If (b <= brightness(i)) Then
                            target.SetPixel(x, y, luminance(i))
                            Exit For
                        End If
                    Next i
                Next y
            Next x
            Return target
        End Function
        ''' <summary>
        ''' <para>
        ''' Fills the <paramref name="values"/> array with an equi distributed set of values
        ''' ranging from <paramref name="min"/> to <paramref name="max"/> by using <paramref name="midPoint"/>
        ''' as a starting point.
        ''' </para>
        ''' <para>
        ''' The method applies recursion on the value of <paramref name="delta"/> that together with
        ''' <paramref name="start" /> identifies the subarray to fill at each call. The value of <paramref name="midPoint"/>
        ''' is used to set the central value of the subarray. Two subarrays are created by using the central position
        ''' and on each subarray <see cref="M:Aneka.Examples.ThreadDemo.WarholThread.Rescale" /> is called by computing
        ''' the value of <paramref name="delta"/> as (<paramref name="delta"/> / 2) and defining the new value of
        ''' <paramref name="midPoint"/> as the:
        ''' <list type="bullet">
        ''' <item><paramref name="min"/> + (<paramref name="midPoint"/> - <paramref name="min"/>) /2 for the left subarray.</item>
        ''' <item><paramref name="midPoint"/> + (<paramref name="max"/> - <paramref name="midPoint"/>) /2 for the right subarray.</item>
        ''' </list>
        ''' The values of <paramref name="min"/> and <paramref name="max"/> are set accordingly.
        ''' </para>
        ''' <para>The recursion terminates when the value of <paramref name="delta"/> becomes zero.</para>
        ''' </summary>
        ''' <param name="delta">Length of the subarray contained in <paramref name="values"/> that will be filled with thresold brightness values.</param>
        ''' <param name="start">Position of the first element of the subarray in <paramref name="values"/>.</param>
        ''' <param name="midPoint">Starting (central) value of the brightness that will be used to generate all the other values.</param>
        ''' <param name="min">Minimum value of the brightness.</param>
        ''' <param name="max">Maximum value of the brightness.</param>
        ''' <param name="values"><see cref="T:System.Array"/> that will be filled with brightness values.</param>
        Protected Sub Rescale(ByVal delta As Integer, ByVal start As Integer, ByVal midPoint As Single, ByVal min As Single, ByVal max As Single, ByVal values As Single())
            If (delta > 0) Then
                Dim newDelta As Integer = (delta / 2)
                If ((start + newDelta) < values.Length) Then
                    values((start + newDelta)) = midPoint
                End If
                Me.Rescale(newDelta, start, (min + ((midPoint - min) / 2.0!)), min, midPoint, values)
                Dim newStart As Integer = ((start + newDelta) + 1)
                If (newStart < values.Length) Then
                    Me.Rescale(newDelta, newStart, (midPoint + ((max - midPoint) / 2.0!)), midPoint, max, values)
                End If
            End If
        End Sub
#End Region

#Region "Properties"
        ''' <summary>
        ''' Gets or sets the <see cref="T:System.Drawing.Image" /> 
        ''' instance that will be filtered. This property is used
        ''' either as input or as output of the filtering Process.
        ''' </summary>
        Public Property Image() As Bitmap
            Get
                Return Me._image
            End Get
            Set(ByVal value As Bitmap)
                Me._image = value
            End Set
        End Property
        ''' <summary>
        ''' Gets or sets the palette used to remap the color
        ''' of <see cref="P:Aneka.Examples.ThreadDemo.Warhol.Image" />.
        ''' space of 
        ''' </summary>
        Public Property Palette() As Color()
            Get
                Return Me._palette
            End Get
            Set(ByVal value As Color())
                Me._palette = value
            End Set
        End Property
#End Region

#Region "Fields"

        ''' <summary>
        ''' Common color set 1: Yellow, Blue Navy, Dark Green.
        ''' </summary>
        Public Shared ReadOnly YellowGreenNavy As Color()
        ''' <summary>
        ''' Common color set 2: Fuchsia, Orange, Dark Blue.
        ''' </summary>
        Public Shared ReadOnly FuchsiaOrangeBlue As Color()
        ''' <summary>
        ''' Common color set 3: Green, Orange, Gainsboro.
        ''' </summary>
        Public Shared ReadOnly GreenOrangeGainsboro As Color()
        ''' <summary>
        ''' Common color set 4: Fuchsia, Dark Olive Green, White Smoke.
        ''' </summary>
        Public Shared ReadOnly FuchsiaGreenWhite As Color()

        ''' <summary>
        ''' <see cref="T:System.Drawing.Image" /> reference that
        ''' contains the instance that will be filtered.
        ''' </summary>
        Protected _image As Bitmap
        ''' <summary>
        ''' Color palette used to remap the color space 
        ''' of <see cref="P:Aneka.Examples.ThreadDemo.Warhol.Image" />.
        ''' </summary>
        Protected _palette As Color()
#End Region

    End Class

End Namespace
