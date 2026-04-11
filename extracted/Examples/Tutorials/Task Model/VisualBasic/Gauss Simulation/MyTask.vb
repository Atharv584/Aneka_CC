Imports System
Imports System.Threading
Imports System.Collections.Generic

Imports Aneka.Entity
Imports Aneka.Tasks
Imports Aneka.Security
Imports Aneka.Data.Entity


Namespace Aneka.Samples.TaskDemo

    ''' <summary>
    ''' Class MyTask. Simple task function wrapping
    ''' the Gaussian normal distribution. It computes
    ''' the value of a given point.
    ''' </summary>
    <Serializable()> _
    Class MyTask
        Implements ITask

#Region "Properties"
        ''' <summary>
        ''' value where to calculate the 
        ''' Gaussian normal distribution.
        ''' </summary>
        Private _x As Double
        ''' <summary>
        ''' Gets, sets the value where to calculate
        ''' the Gaussian 
        ''' </summary>
        Public Property X() As Double
            Get
                Return Me._x
            End Get
            Set(ByVal value As Double)
                Me._x = value
            End Set
        End Property


        ''' <summary>
        ''' value where to calculate the 
        ''' Gaussian normal distribution.
        ''' </summary>
        Private _result As Double
        ''' <summary>
        ''' Gets, sets the value where to calculate
        ''' the Gaussian normal distribution.
        ''' </summary>
        Public Property Result() As Double
            Get
                Return Me._result
            End Get
            Set(ByVal value As Double)
                Me._result = value
            End Set
        End Property
#End Region

#Region "ITask Members"
        ''' <summary>     
        ''' Evaluate the Gaussian normal distribution
        ''' for the given value of x.
        ''' </summary>
        Public Sub Execute() Implements ITask.Execute

            Me.Result = (1 / Math.Sqrt(2 * Math.PI)) * Math.Exp(-(Me.X * Me.X) / 2)
            Console.WriteLine("{0} : {1}", Me.X, Me.Result)

        End Sub
#End Region

    End Class


End Namespace