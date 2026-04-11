/****** Object:  Table [dbo].[Entities]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Entities]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Entities](
	[Id] [varchar](36) NOT NULL,
 CONSTRAINT [PK_Entities] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
/****** Object:  Table [dbo].[DynamicNodeInfos]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[DynamicNodeInfos]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[DynamicNodeInfos](
	[NodeId] [varchar](36) NOT NULL,
        [Name] [varchar](200) NULL,
	[DoneWorkUnits] [int] NOT NULL,
	[FailedWorkUnits] [int] NOT NULL,
	[ActiveWorkUnits] [int] NOT NULL,
	[QueuedWorkUnits] [int] NOT NULL,
	[Quarantine] [bit] NULL,
 CONSTRAINT [PK_dbo.DynamicNodeInfo] PRIMARY KEY CLUSTERED 
(
	[NodeId] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
/****** Object:  Table [dbo].[Credentials]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Credentials]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Credentials](
	[UserName] [varchar](36) NOT NULL,
	[Password] [varchar](36) NOT NULL,
	[FullName] [varchar](100) NULL,
	[Description] [varchar](200) NULL,
 CONSTRAINT [PK_Credentials] PRIMARY KEY CLUSTERED 
(
	[UserName] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
/****** Object:  Table [dbo].[ApplicationView]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING OFF
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ApplicationView]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[ApplicationView](
	[Id] [varchar](36) NOT NULL,
	[UserId] [varchar](50) NOT NULL,
	[Description] [varchar](255) NOT NULL,
	[StartTime] [datetime] NOT NULL,
	[FinishTime] [datetime] NOT NULL,
	[AvgCompletionTime] [bigint] NOT NULL,
	[AvgStageOutTime] [bigint] NOT NULL,
	[AvgWaitingTime] [bigint] NOT NULL,
	[EstimatedCompletionTime] [bigint] NOT NULL,
	[Total] [smallint] NOT NULL,
	[Completed] [smallint] NOT NULL,
	[Failed] [smallint] NOT NULL,
	[Aborted] [smallint] NOT NULL,
	[Queued] [smallint] NOT NULL,
	[Running] [smallint] NOT NULL,
	[StagingIn] [smallint] NOT NULL,
	[StagingOut] [smallint] NOT NULL,
	[Unsubmitted] [smallint] NOT NULL,
	[Rejected] [smallint] NOT NULL,
	[Unknown] [smallint] NOT NULL,
	[Resources] [smallint] NOT NULL,
	[Cost] [decimal](14, 4) NOT NULL,
	[MasterService] [varchar](255) NOT NULL,
 CONSTRAINT [PK_ApplicationView] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
/****** Object:  Table [dbo].[ApplicationStorageData]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ApplicationStorageData]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[ApplicationStorageData](
	[ApplicationId] [varchar](36) NOT NULL,
	[UserId] [varchar](36) NOT NULL,
	[ServiceName] [varchar](50) NOT NULL,
	[ServiceUri] [varchar](50) NOT NULL,
 CONSTRAINT [PK_ApplicationStorageData_1] PRIMARY KEY CLUSTERED 
(
	[ApplicationId] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
/****** Object:  Table [dbo].[Groups]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Groups]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Groups](
	[GroupName] [varchar](36) NOT NULL,
 CONSTRAINT [PK_Groups] PRIMARY KEY CLUSTERED 
(
	[GroupName] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
/****** Object:  Table [dbo].[ReportData]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ReportData]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[ReportData](
	[Id] [bigint] IDENTITY(1,1) NOT NULL,
	[Node] [varchar](200) NOT NULL,
	[ServiceName] [varchar](200) NOT NULL,
	[Date] [bigint] NOT NULL,
	[Type] [varchar](200) NOT NULL,
	[Format] [tinyint] NOT NULL,
	[BinaryData] [varbinary](max) NULL,
	[TextData] [varchar](max) NULL,
 CONSTRAINT [PK_ReportData] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
/****** Object:  Table [dbo].[WorkUnitStates]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[WorkUnitStates]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[WorkUnitStates](
	[Id] [smallint] NOT NULL,
	[StateName] [varchar](20) NOT NULL,
	[Description] [varchar](255) NOT NULL,
 CONSTRAINT [PK_WorkUnitStates] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
/****** Object:  Table [dbo].[WorkUnitView]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING OFF
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[WorkUnitView]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[WorkUnitView](
	[Id] [varchar](36) NOT NULL,
	[Application] [varchar](36) NOT NULL,
	[Description] [varchar](255) NOT NULL,
	[Name] [varchar](255) NOT NULL,
	[SubmittedNode] [varchar](255) NULL,
	[Status] [varchar](32) NOT NULL,
	[SubmitTime] [datetime] NOT NULL,
	[ScheduleTime] [datetime] NULL,
	[CompleteTime] [datetime] NULL,
 CONSTRAINT [PK_WorkUnitView] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
/****** Object:  StoredProcedure [dbo].[RemoveGroup]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[RemoveGroup]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[RemoveGroup]
	@GroupName VARCHAR(36)
AS
BEGIN
	SET NOCOUNT ON;
	DELETE FROM Groups WHERE Groups.GroupName = @GroupName;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[SaveReportData]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[SaveReportData]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[SaveReportData]
    @Node VARCHAR(200),
    @ServiceName VARCHAR(200),
    @Date bigint,
    @Type VARCHAR(200),
    @Format tinyint,
    @BinaryData varbinary(max) = NULL,
    @TextData varchar(max) = NULL
AS
BEGIN
	SET NOCOUNT ON;
	
	INSERT INTO dbo.ReportData
	(
	    Node,
	    ServiceName,
		Date,
		Type,
                Format,
		BinaryData,
                TextData
	)
	VALUES
	(   
	    @Node,
	    @ServiceName,
		@Date,
		@Type,
                @Format,
		@BinaryData,
                @TextData
	);
END
' 
END
-- $$
/****** Object:  Table [dbo].[ResourceView]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING OFF
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ResourceView]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[ResourceView](
	[Resource] [varchar](255) NOT NULL,
	[Application] [varchar](36) NOT NULL,
	[ResourceCost] [decimal](14, 4) NOT NULL,
	[Consumption] [float] NOT NULL,
	[CompletedTasks] [smallint] NOT NULL,
	[FailedTasks] [smallint] NOT NULL,
	[AbortedTasks] [smallint] NOT NULL,
	[RejectedTasks] [smallint] NOT NULL,
 CONSTRAINT [PK_ResourceView] PRIMARY KEY CLUSTERED 
(
	[Resource] ASC,
	[Application] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
/****** Object:  StoredProcedure [dbo].[UpdateDynamicNodeInfo]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[UpdateDynamicNodeInfo]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[UpdateDynamicNodeInfo] 
	@NodeId VARCHAR(36),
        @Name VARCHAR (200),
	@DoneWorkUnits int = 0,
	@FailedWorkUnits int = 0,
	@QueuedWorkUnits int = 0,
	@ActiveWorkUnits int = 0,
	@Quarantine bit = NULL
AS
BEGIN
	UPDATE 
		dbo.DynamicNodeInfos 
		
	SET 
		Name = @Name,
		DoneWorkUnits = @DoneWorkUnits, 
		FailedWorkUnits = @FailedWorkUnits,
		QueuedWorkUnits = @QueuedWorkUnits, 
		ActiveWorkUnits = @ActiveWorkUnits,
		Quarantine = CASE WHEN @Quarantine IS NULL THEN Quarantine ELSE @Quarantine END
		
	WHERE 
		NodeId=@NodeId
	;

	SELECT @@ROWCOUNT;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[UpdateCredential]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[UpdateCredential]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[UpdateCredential]
	@UserName VARCHAR(36),
	@Password VARCHAR(36),
	@FullName VARCHAR(100),
	@Description VARCHAR(200)
AS
BEGIN
	UPDATE Credentials 
	SET
		Credentials.Password = @Password,
		Credentials.FullName = @FullName,
		Credentials.Description = @Description
	WHERE
		Credentials.UserName = @UserName;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[RemoveCredential]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[RemoveCredential]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[RemoveCredential] 
	@UserName VARCHAR(36)
AS
BEGIN
	DELETE FROM dbo.Credentials WHERE UserName = @UserName;	
	SELECT @@ROWCOUNT;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[RemoveApplicationView]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[RemoveApplicationView]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[RemoveApplicationView] 
	-- Add the parameters for the stored procedure here
	@Id VARCHAR(36)
AS
BEGIN
	DELETE from dbo.ApplicationView where Id=@Id;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[RemoveApplicationStorageData]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[RemoveApplicationStorageData]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[RemoveApplicationStorageData]
	@ApplicationId VARCHAR(36),
	@ServiceUri VARCHAR(100) = NULL,
	@serviceName VARCHAR(50) = NULL
AS
BEGIN
	DELETE FROM 

		dbo.ApplicationStorageData 
	WHERE 
		ApplicationId = @ApplicationId 
	AND
		ServiceUri = CASE WHEN @ServiceUri IS NULL THEN  ServiceUri ELSE @ServiceUri END 
	AND
		ServiceName = CASE WHEN @ServiceName IS NULL THEN  ServiceName ELSE @ServiceName END
	;
	
	SELECT @@ROWCOUNT;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetReportData]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetReportData]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetReportData]
	@Type     VARCHAR(200),
	@FromDate bigint,
	@ToDate   bigint	
AS
BEGIN
   SET NOCOUNT ON;
   SELECT 
       Node,
       ServiceName,
       Date, 
       Format, 
       BinaryData,
       TextData 
   FROM dbo.ReportData
   WHERE Date >= @FromDate AND Date <= @ToDate
     AND Type = @Type
   ORDER BY Date;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetDynamicNodeInfo]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetDynamicNodeInfo]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetDynamicNodeInfo] 
	-- Add the parameters for the stored procedure here
	@NodeId VARCHAR(36)
AS
BEGIN
	SELECT 
		Name,
		DoneWorkUnits, 
		FailedWorkUnits, 
		ActiveWorkUnits, 
		QueuedWorkUnits,
		Quarantine
	FROM 
		DynamicNodeInfos
	WHERE 
		NodeId = @NodeId
	;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetCredentials]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetCredentials]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetCredentials]
	@UserName VARCHAR(36)	
AS
BEGIN
	SELECT
		Credentials.UserName,
		Credentials.Password,
		Credentials.FullName,
		Credentials.Description
	FROM
		Credentials
	WHERE
		Credentials.UserName = CASE WHEN @UserName IS NULL THEN 
						Credentials.UserName 
					    ELSE 
					        @UserName 
					    END;  	
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetApplicationViewByUser]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetApplicationViewByUser]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetApplicationViewByUser] 
	-- Add the parameters for the stored procedure here
	@UserId VARCHAR(50)= NULL
AS
BEGIN
	SELECT
		dbo.ApplicationView.Id,
		dbo.ApplicationView.UserId,
		dbo.ApplicationView.Description,
		dbo.ApplicationView.StartTime,
		dbo.ApplicationView.FinishTime,
		dbo.ApplicationView.AvgCompletionTime,
		dbo.ApplicationView.AvgStageOutTime,
		dbo.ApplicationView.AvgWaitingTime,
		dbo.ApplicationView.EstimatedCompletionTime,
		dbo.ApplicationView.Total,
		dbo.ApplicationView.Completed,
		dbo.ApplicationView.Failed,
		dbo.ApplicationView.Aborted,
		dbo.ApplicationView.Queued,
		dbo.ApplicationView.Running,
		dbo.ApplicationView.StagingIn,
		dbo.ApplicationView.StagingOut,
		dbo.ApplicationView.Unsubmitted,
		dbo.ApplicationView.Rejected,
		dbo.ApplicationView.Unknown,
		dbo.ApplicationView.Resources,
                dbo.ApplicationView.Cost,
		dbo.ApplicationView.MasterService

	from dbo.ApplicationView
		
	WHERE 
		dbo.ApplicationView.UserId = CASE WHEN @UserId IS NULL THEN UserId ELSE @UserId END
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetApplicationViewByTime]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetApplicationViewByTime]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetApplicationViewByTime]
	@FromDate DateTime,
	@ToDate DateTime
AS
BEGIN
   	SELECT
		dbo.ApplicationView.Id,
		dbo.ApplicationView.UserId,
		dbo.ApplicationView.Description,
		dbo.ApplicationView.StartTime,
		dbo.ApplicationView.FinishTime,
		dbo.ApplicationView.AvgCompletionTime,
		dbo.ApplicationView.AvgStageOutTime,
		dbo.ApplicationView.AvgWaitingTime,
		dbo.ApplicationView.EstimatedCompletionTime,
		dbo.ApplicationView.Total,
		dbo.ApplicationView.Completed,
		dbo.ApplicationView.Failed,
		dbo.ApplicationView.Aborted,
		dbo.ApplicationView.Queued,
		dbo.ApplicationView.Running,
		dbo.ApplicationView.StagingIn,
		dbo.ApplicationView.StagingOut,
		dbo.ApplicationView.Unsubmitted,
		dbo.ApplicationView.Rejected,
		dbo.ApplicationView.Unknown,
		dbo.ApplicationView.Resources,
		dbo.ApplicationView.Cost,
		dbo.ApplicationView.MasterService

	from dbo.ApplicationView
		
	WHERE 
		dbo.ApplicationView.FinishTime >= @FromDate AND dbo.ApplicationView.FinishTime <= @ToDate;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetApplicationView]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetApplicationView]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetApplicationView] 
	-- Add the parameters for the stored procedure here
	@Id VARCHAR(36)
AS
BEGIN
	SELECT
	dbo.ApplicationView.Id,
	dbo.ApplicationView.UserId,
	dbo.ApplicationView.Description,
	dbo.ApplicationView.StartTime,
	dbo.ApplicationView.FinishTime,
	dbo.ApplicationView.AvgCompletionTime,
	dbo.ApplicationView.AvgStageOutTime,
	dbo.ApplicationView.AvgWaitingTime,
	dbo.ApplicationView.EstimatedCompletionTime,
	dbo.ApplicationView.Total,
	dbo.ApplicationView.Completed,
	dbo.ApplicationView.Failed,
	dbo.ApplicationView.Aborted,
	dbo.ApplicationView.Queued,
	dbo.ApplicationView.Running,
	dbo.ApplicationView.StagingIn,
	dbo.ApplicationView.StagingOut,
	dbo.ApplicationView.Unsubmitted,
	dbo.ApplicationView.Rejected,
	dbo.ApplicationView.Unknown,
	dbo.ApplicationView.Resources,
        dbo.ApplicationView.Cost,
	dbo.ApplicationView.MasterService

	from dbo.ApplicationView
		
	WHERE 
		dbo.ApplicationView.Id = @Id
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetApplicationStorageData]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetApplicationStorageData]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetApplicationStorageData]
	@ApplicationId VARCHAR(36) = NULL
AS
BEGIN
	SELECT 
		ApplicationId,
                UserId, 
		ServiceUri, 
		ServiceName 
	FROM 
		dbo.ApplicationStorageData 
	WHERE 
		ApplicationId = CASE WHEN @ApplicationId IS NULL THEN ApplicationId ELSE @ApplicationId END
	;
END
' 
END
-- $$
/****** Object:  Table [dbo].[GroupPermissions]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GroupPermissions]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[GroupPermissions](
	[GroupName] [varchar](36) NOT NULL,
	[PermissionName] [varchar](36) NOT NULL,
 CONSTRAINT [PK_dbo.GroupPermissions] PRIMARY KEY CLUSTERED 
(
	[GroupName] ASC,
	[PermissionName] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
/****** Object:  Table [dbo].[GroupCredentials]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GroupCredentials]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[GroupCredentials](
	[GroupName] [varchar](36) NOT NULL,
	[UserName] [varchar](36) NOT NULL,
 CONSTRAINT [PK_GroupCredentials] PRIMARY KEY CLUSTERED 
(
	[GroupName] ASC,
	[UserName] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
/****** Object:  StoredProcedure [dbo].[CleanCredentialStore]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[CleanCredentialStore]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[CleanCredentialStore]
AS
BEGIN
	DELETE FROM dbo.Credentials;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[CleanReportingStore]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[CleanReportingStore]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[CleanReportingStore]
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	DELETE FROM dbo.ReportData;

END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[AddDynamicNodeInfo]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[AddDynamicNodeInfo]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[AddDynamicNodeInfo] 
	@NodeId VARCHAR(36),
	@Name VARCHAR (200),
	@DoneWorkUnits int = 0,
	@FailedWorkUnits int = 0,
	@QueuedWorkUnits int = 0,
	@ActiveWorkUnits int = 0,
	@Quarantine bit = 0
AS
BEGIN
	INSERT INTO 
		dbo.DynamicNodeInfos
		(
			NodeId, 
			Name,
			DoneWorkUnits, 
			FailedWorkUnits, 
			QueuedWorkUnits, 
			ActiveWorkUnits,
			Quarantine
		) 
		
	VALUES 
		(
			@NodeId,
			@Name,
			@DoneWorkUnits,
			@FailedWorkUnits,
			@QueuedWorkUnits,
			@ActiveWorkUnits,
			@Quarantine 
		);

	SELECT @@ROWCOUNT;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[AddCredential]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[AddCredential]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[AddCredential] 
	@UserName VARCHAR(36), 
	@Password VARCHAR(36), 
	@FullName VARCHAR(100), 
	@Description VARCHAR(200)
AS
BEGIN
	INSERT INTO dbo.Credentials
	(
		UserName,
		Password,
		FullName,
		Description
	)
	VALUES
	(
		@UserName,
		@Password,
		@FullName,
		@Description   
	);
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[AddApplicationView]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[AddApplicationView]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[AddApplicationView] 
	-- Add the parameters for the stored procedure here
	@Id VARCHAR(36),
	@UserId VARCHAR(50),
	@Description VARCHAR(255),
	@StartTime DATETIME,
	@FinishTime DATETIME,
	@AvgCompletionTime bigint,
	@AvgStageOutTime bigint,
	@AvgWaitingTime bigint,
	@EstimatedCompletionTime bigint,
	@Total smallint,
	@Completed smallint,
	@Failed smallint,
	@Aborted smallint,
	@Queued smallint,
	@Running smallint,
	@StagingIn smallint,
	@StagingOut smallint,
	@Unsubmitted smallint,
	@Rejected smallint,
	@Unknown smallint,
	@Resources smallint,
        @Cost decimal(14,4),
	@MasterService VARCHAR(255)
AS
BEGIN
	INSERT INTO
		dbo.ApplicationView
		(
	Id,
	UserId,
	Description,
	StartTime,
	FinishTime,
	AvgCompletionTime,
	AvgStageOutTime,
	AvgWaitingTime,
	EstimatedCompletionTime,
	Total,
	Completed,
	Failed,
	Aborted,
	Queued,
	Running,
	StagingIn,
	StagingOut,
	Unsubmitted,
	Rejected,
	Unknown,
	Resources,
        Cost,
	MasterService
		) 
		
	VALUES 
		(
	@Id,
	@UserId,
	@Description,
	@StartTime,
	@FinishTime,
	@AvgCompletionTime,
	@AvgStageOutTime,
	@AvgWaitingTime,
	@EstimatedCompletionTime,
	@Total,
	@Completed,
	@Failed,
	@Aborted,
	@Queued,
	@Running,
	@StagingIn,
	@StagingOut,
	@Unsubmitted,
	@Rejected,
	@Unknown,
	@Resources,
        @Cost,
	@MasterService
		);
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[AddApplicationStorageData]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[AddApplicationStorageData]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[AddApplicationStorageData]
	@ApplicationId VARCHAR(36),
        @UserId  VARCHAR(36),
	@ServiceUri VARCHAR(50),
	@ServiceName VARCHAR(50)
AS
BEGIN

	INSERT INTO 
		dbo.ApplicationStorageData(ApplicationId,UserId,ServiceUri,ServiceName) 
	VALUES 
		(@ApplicationId, @UserId, @ServiceUri, @ServiceName)
	;

	SELECT @@ROWCOUNT;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[AddGroup]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[AddGroup]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[AddGroup] 
	@GroupName VARCHAR(36)
AS
BEGIN
	INSERT INTO dbo.Groups
	(
		GroupName
	)
	VALUES
	(
		@GroupName
	);
END
' 
END
-- $$
/****** Object:  Table [dbo].[Applications]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Applications]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Applications](
	[Id] [varchar](36) NOT NULL,
	[DisplayName] [varchar](50) NOT NULL,
	[UseFileTransfer] [bit] NOT NULL,
	[UserCredential] [varbinary](max) NULL,
	[CreatedDateTime] [datetime] NULL,
	[FinishedDateTime] [datetime] NULL,
	[State] [smallint] NOT NULL,
	[UserCredentialLength] [bigint] NULL,
	[StorageServerUri] [varchar](100) NULL,
	[ManagerUri] [varchar](100) NULL,
	[ManagerServiceName] [varchar](50) NULL,
	[Metadata] [varbinary](max) NULL,
 CONSTRAINT [PK_Applications] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
IF NOT EXISTS (SELECT * FROM ::fn_listextendedproperty(N'MS_Description' , N'SCHEMA',N'dbo', N'TABLE',N'Applications', N'COLUMN',N'State'))
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'1 Unsubmitted, 2 Submitted, 4 Running, 8 Finished, 16 Error' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'Applications', @level2type=N'COLUMN',@level2name=N'State'
-- $$
/****** Object:  Table [dbo].[FileStorageData]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[FileStorageData]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[FileStorageData](
	[OwnerId] [varchar](36) NOT NULL,
	[FilePath] [varchar](100) NOT NULL,
	[FileDataType] [smallint] NOT NULL,
	[FileSize] [int] NOT NULL,
	[Status] [smallint] NOT NULL,
	[ApplicationId] [varchar](36) NOT NULL,
	[StartTime] [datetime] NULL,
	[FinishTime] [datetime] NULL,
	[RemoteEndPoint] [varchar](100) NOT NULL,
 CONSTRAINT [PK_FileStorageData] PRIMARY KEY CLUSTERED 
(
	[OwnerId] ASC,
	[FilePath] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
IF NOT EXISTS (SELECT * FROM ::fn_listextendedproperty(N'MS_Description' , N'SCHEMA',N'dbo', N'TABLE',N'FileStorageData', N'COLUMN',N'Status'))
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'1 uploading, 2 downloading, 3 present, 4 error' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'FileStorageData', @level2type=N'COLUMN',@level2name=N'Status'
-- $$
/****** Object:  Table [dbo].[Files]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Files]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[Files](
	[FileType] [smallint] NOT NULL,
	[FileName] [varchar](1024) NOT NULL,
	[OwnerId] [varchar](36) NOT NULL,
	[DefaultServerUri] [varchar](50) NULL,
	[Attributes] [smallint] NOT NULL,
	[Ready] [bit] NOT NULL,
	[StorageBucketId] [varchar](50) NULL,
	[VirtualPath] [varchar](1024) NULL,
 CONSTRAINT [PK_Files_1] PRIMARY KEY CLUSTERED 
(
	[FileType] ASC,
	[FileName] ASC,
	[OwnerId] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
IF NOT EXISTS (SELECT * FROM ::fn_listextendedproperty(N'MS_Description' , N'SCHEMA',N'dbo', N'TABLE',N'Files', N'COLUMN',N'FileType'))
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'0 for INPUT, 1 for OUTPUT, 2  for INOUT, 3 for SHARED, 4 for ALL' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'Files', @level2type=N'COLUMN',@level2name=N'FileType'
-- $$
IF NOT EXISTS (SELECT * FROM ::fn_listextendedproperty(N'MS_Description' , N'SCHEMA',N'dbo', N'TABLE',N'Files', N'COLUMN',N'FileName'))
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'relative path to ther file in its storage location' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'Files', @level2type=N'COLUMN',@level2name=N'FileName'
-- $$
IF NOT EXISTS (SELECT * FROM ::fn_listextendedproperty(N'MS_Description' , N'SCHEMA',N'dbo', N'TABLE',N'Files', N'COLUMN',N'DefaultServerUri'))
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Uri of the storage server maintaining the file' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'Files', @level2type=N'COLUMN',@level2name=N'DefaultServerUri'
-- $$
/****** Object:  StoredProcedure [dbo].[ClearReportData]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[ClearReportData]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[ClearReportData]
	@Type varchar(200) = NULL,
	@FromDate bigint = NULL,
	@ToDate bigint = NULL
AS
BEGIN
	SET NOCOUNT ON;
	DELETE FROM dbo.ReportData
	WHERE Type = CASE WHEN @Type IS NULL THEN Type ELSE @Type END AND
		  Date >= CASE WHEN @FromDate IS NULL THEN Date ELSE @FromDate END AND
          Date <= CASE WHEN @ToDate IS NULL THEN Date ELSE @ToDate END;
              
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[CountCredentials]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[CountCredentials]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[CountCredentials]
	@UserName VARCHAR (36)
AS
BEGIN
	SELECT
		COUNT(*)
	FROM
		Credentials
	WHERE
		Credentials.UserName = @UserName;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[CountGroups]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[CountGroups]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[CountGroups]
	@GroupName VARCHAR(36)
AS
BEGIN
	SELECT
		COUNT(*)
	FROM
		Groups
	WHERE
		Groups.GroupName = @GroupName;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[CreateApplication]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[CreateApplication]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[CreateApplication] 
	@ApplicationID VARCHAR(36), 
	@DisplayName VARCHAR(50),
	@UseFileTransfer BIT 		= 0,
	@UserCredential VARBINARY(MAX) 	= NULL,
	@CreatedDateTime DATETIME,
	@FinishedDateTime DATETIME 	= NULL,
	@State SMALLINT 		= 0,
	@UserCredentialLength BIGINT 	= 0,
	@StorageServerUri VARCHAR(100) 	= NULL,
	@ManagerUri VARCHAR(100) 	= NULL,
	@ManagerServiceName VARCHAR(50) = NULL,
	@Metadata varbinary(max)  = NULL
AS
BEGIN

	BEGIN TRANSACTION
	INSERT INTO dbo.Entities(ID) VALUES(@ApplicationID);
			
	INSERT 
		INTO dbo.Applications
		(
			ID, 
			DisplayName, 
			UseFileTransfer, 
			UserCredential,
			CreatedDateTime,
			FinishedDateTime,
			State,
			UserCredentialLength,
			StorageServerUri,
			ManagerUri,
			ManagerServiceName,
                        Metadata
		)
		VALUES 
		(
			@ApplicationID, 
			@DisplayName, 
			@UseFileTransfer, 
			@UserCredential, 
			@CreatedDateTime,
			@FinishedDateTime,
			@State,
			@UserCredentialLength,
			@StorageServerUri,
			@ManagerUri,
			@ManagerServiceName,
                        @Metadata
		);
	SELECT COUNT(Id) FROM dbo.Applications WHERE dbo.Applications.Id = @ApplicationId;
	COMMIT WORK;
		 
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[CountFiles]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[CountFiles]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[CountFiles]
	@OwnerId varchar(36)= NULL,
	@FileType smallint = NULL
AS
BEGIN
	SELECT Count(*) FROM dbo.Files
	WHERE
		OwnerId = CASE WHEN @OwnerId is null THEN OwnerId ELSE @OwnerId END
	AND
		FileType = CASE WHEN @FileType is null THEN FileType ELSE @FileType END
	;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[CountApplications]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[CountApplications]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[CountApplications] 
	@ApplicationId VARCHAR(36) = NULL
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	-- [CV] NOTE: this screws the application code that expects
	--            to have the number of rows inserted back from
	--	      the procedure, so we comment it out..
	-- SET NOCOUNT ON;

	SELECT 
		COUNT(Id) 
	FROM 
		dbo.Applications 
	WHERE 
		dbo.Applications.Id = CASE WHEN @ApplicationId IS NULL THEN dbo.Applications.Id ELSE @ApplicationId END
	;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[CleanAccountingStore]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[CleanAccountingStore]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[CleanAccountingStore]
AS	
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	DELETE FROM dbo.ApplicationView;
	DELETE FROM dbo.ResourceView;
	DELETE FROM dbo.WorkUnitView;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[AddWorkUnitView]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[AddWorkUnitView]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[AddWorkUnitView] 
	-- Add the parameters for the stored procedure here
	@Id VARCHAR(36),
	@Application VARCHAR(36),
	@Description VARCHAR(255),
	@Name VARCHAR(255),
	@SubmittedNode VARCHAR(255) = NULL,
	@Status VARCHAR(32),
	@SubmitTime DATETIME,
	@ScheduleTime DATETIME = NULL,
	@CompleteTime DATETIME = NULL
AS
BEGIN
	INSERT INTO
		dbo.WorkUnitView
		(
			Id,
			[Application],
			Description,
			[Name],
			SubmittedNode,
			Status,
			SubmitTime,
			ScheduleTime,
			CompleteTime
		) 
		
	VALUES 
		(
			@Id,
			@Application,
			@Description,
			@Name,
			@SubmittedNode,
			@Status,
			@SubmitTime,
			@ScheduleTime,
			@CompleteTime
		);
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[AddResourceView]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[AddResourceView]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[AddResourceView] 
	-- Add the parameters for the stored procedure here
	@Resource VARCHAR(255),
	@Application VARCHAR(36),
	@ResourceCost DECIMAL(18,0),
	@Consumption Float,
	@CompletedTasks smallint,
	@FailedTasks smallint,
	@AbortedTasks smallint,
	@RejectedTasks smallint
AS
BEGIN
	INSERT INTO
		dbo.ResourceView
		(
			Resource,
			[Application],
			ResourceCost,
			Consumption,
			CompletedTasks,
			FailedTasks,
			AbortedTasks,
			RejectedTasks
		) 
		
	VALUES 
		(
			@Resource,
			@Application,
			@ResourceCost,
			@Consumption,
			@CompletedTasks,
			@FailedTasks,
			@AbortedTasks,
			@RejectedTasks
		);
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[AddGroupPermission]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[AddGroupPermission]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[AddGroupPermission]
	@GroupName VARCHAR(36),
	@PermissionName VARCHAR (36)
AS
BEGIN
	BEGIN TRY
		INSERT INTO dbo.GroupPermissions
		(
			GroupName,
			PermissionName
		)
		VALUES
		(
			@GroupName,
			@PermissionName
		);
	END TRY
	BEGIN CATCH
	-- Ignore attempt to insert duplicates
	END CATCH
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[AddGroupCredential]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[AddGroupCredential]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[AddGroupCredential] 
	@GroupName VARCHAR(36),
	@UserName  VARCHAR(36)
AS
BEGIN
	BEGIN TRY
		INSERT INTO dbo.GroupCredentials
		(
			GroupName,
			UserName
		)
		VALUES
		(
			@GroupName,
			@UserName
		);
	END TRY
	BEGIN CATCH
	-- Ignore attempt to insert duplicates
	END CATCH
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[AddFileStorageData]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[AddFileStorageData]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[AddFileStorageData]
	@OwnerId VARCHAR(36),
	@FilePath VARCHAR(100),
        @FileDataType smallint = 0,
	@FileSize int,
	@Status smallint = 0,
	@ApplicationId varchar(36),
        @StartTime datetime = NULL,
        @FinishTime datetime = NULL,
        @RemoteEndPoint VARCHAR(100)
AS
BEGIN
	INSERT INTO dbo.FileStorageData
	    (
		OwnerId, 
		FilePath, 
                FileDataType, 
		FileSize,
		Status, 
		ApplicationId,
                StartTime,
                FinishTime,
                RemoteEndPoint
	    )
	VALUES
	    (
		@OwnerId, 
		@FilePath,
                @FileDataType,                 
		@FileSize, 
		@Status, 
		@ApplicationId,
                @StartTime,
                @FinishTime,
                @RemoteEndPoint
	    )
	;

	SELECT @@ROWCOUNT;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[AddFile]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[AddFile]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE  [dbo].[AddFile]
	@FileName VARCHAR(1024),
	@DefaultServerUri VARCHAR(50) 	= NULL,
	@OwnerId VARCHAR(36),
	@FileType SMALLINT,
	@Attributes SMALLINT,
	@Ready BIT,
        @StorageBucketId VARCHAR(50) = NULL,
        @VirtualPath VARCHAR(1024) = NULL
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	-- [CV] NOTE: this prevent the stored procedure from returning
	-- 	      the number of rows added during the call. Hence,
	--	      we comment it out.
	-- SET NOCOUNT ON;

	-- Insert statements for procedure here
	INSERT INTO dbo.Files 
	(
		DefaultServerUri, 
		FileName, 
		OwnerId, 
		FileType, 
		Attributes,
		Ready,
                StorageBucketId,
                VirtualPath
	) 
	VALUES 
	(
		@DefaultServerUri, 
		@FileName, 
		@OwnerId, 
		@FileType, 
		@Attributes, 
		@Ready,                
                @StorageBucketId,
                @VirtualPath
	);

	SELECT @@ROWCOUNT;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[CleanFileStore]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[CleanFileStore]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[CleanFileStore]
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	DELETE FROM dbo.ApplicationStorageData;
	DELETE FROM dbo.FileStorageData;

END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetWorkUnitViewByApplication]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetWorkUnitViewByApplication]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetWorkUnitViewByApplication]
	-- Add the parameters for the stored procedure here
	@Application VARCHAR(36)
AS
BEGIN
	SELECT
		dbo.WorkUnitView.Id,
		dbo.WorkUnitView.Application,
		dbo.WorkUnitView.Description,
		dbo.WorkUnitView.Name,
		dbo.WorkUnitView.SubmittedNode,
		dbo.WorkUnitView.Status,
		dbo.WorkUnitView.SubmitTime,
		dbo.WorkUnitView.ScheduleTime,
		dbo.WorkUnitView.CompleteTime

	from dbo.WorkUnitView
		
	WHERE 
		dbo.WorkUnitView.Application = @Application
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetPermissions]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetPermissions]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetPermissions]
	@GroupName VARCHAR(36)
AS
BEGIN
	SELECT
		GroupPermissions.PermissionName
	FROM
		GroupPermissions
	WHERE
		GroupPermissions.GroupName = @GroupName;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetGroupsAndPermissions]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetGroupsAndPermissions]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetGroupsAndPermissions]
	@UserName VARCHAR(36) = NULL
AS
BEGIN
	IF @UserName IS NULL 
	BEGIN 
		SELECT
			Groups.GroupName, GroupPermissions.PermissionName
		FROM
			Groups LEFT JOIN GroupPermissions
		ON
			Groups.GroupName = GroupPermissions.GroupName;
	END
	ELSE
	BEGIN
		SELECT 
			Groups.GroupName, GroupPermissions.PermissionName
		FROM
			GroupCredentials INNER JOIN Groups ON GroupCredentials.GroupName = Groups.GroupName
			LEFT JOIN GroupPermissions ON Groups.GroupName = GroupPermissions.GroupName
		WHERE
			GroupCredentials.UserName = @UserName;
			
	END

END
'
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetFileStorageData]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetFileStorageData]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetFileStorageData]
	@FilePath VARCHAR(100) 		= NULL,
	@OwnerId VARCHAR(36) 		= NULL,
	@ApplicationId VARCHAR(36) 	= NULL
AS
BEGIN
	SELECT
		OwnerId, 
		FilePath, 
                FileDataType, 
		FileSize,
		Status,
                StartTime,
		FinishTime,
                RemoteEndPoint
	FROM
		FileStorageData
	WHERE 
		FilePath = CASE WHEN @FilePath IS NULL THEN FilePath ELSE @FilePath END
	AND 
		OwnerId = CASE WHEN @OwnerId IS NULL THEN OwnerId ELSE @OwnerId END
	AND 
		ApplicationId = CASE WHEN @ApplicationId IS NULL THEN ApplicationId ELSE @ApplicationId END
	;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetFiles]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetFiles]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetFiles]
	@OwnerId VARCHAR(36) 	= NULL,
	@FileType SMALLINT	= NULL,
	@Ready BIT 		= NULL,
	@Attributes SMALLINT	= NULL
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	-- SET NOCOUNT ON;

	SELECT 
		dbo.Files.FileName,
		dbo.Files.FileType,
		dbo.Files.OwnerId,
		dbo.Files.DefaultServerUri,
		dbo.Files.Attributes,
		dbo.Files.Ready,
		dbo.Files.StorageBucketId,
                dbo.Files.VirtualPath
	FROM
		dbo.Files 
	WHERE
		dbo.Files.FileType = CASE WHEN @FileType IS NULL THEN dbo.Files.FileType ELSE @FileType END
	AND 
		dbo.Files.OwnerId = CASE WHEN @OwnerId IS NULL THEN dbo.Files.OwnerId ELSE @OwnerId END
	AND
		dbo.Files.Attributes = CASE WHEN @Attributes is NULL THEN dbo.Files.Attributes ELSE @Attributes END
	AND
		dbo.Files.Ready = CASE WHEN @Ready is NULL THEN dbo.Files.Ready ELSE @Ready END
	ORDER BY 
		dbo.Files.OwnerId ASC, 
		dbo.Files.FileName ASC,
		dbo.Files.FileType ASC;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetApplicationState]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetApplicationState]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetApplicationState]
	@ApplicationID	VARCHAR(36) = NULL
AS
BEGIN
	SELECT 
		dbo.Applications.State
	FROM 
		dbo.Applications
	WHERE 
		dbo.Applications.Id = @ApplicationID 
	;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetCredentialsWithGroupsByGroupName]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetCredentialsWithGroupsByGroupName]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetCredentialsWithGroupsByGroupName]
	@GroupName VARCHAR (36)
AS
BEGIN
	SELECT
		Credentials.UserName,
		Credentials.Password,
		Credentials.FullName,
		Credentials.Description,
		GroupCredentials.GroupName
	FROM
		Credentials JOIN GroupCredentials
	ON
		Credentials.UserName = GroupCredentials.UserName
	WHERE      
		1 = (CASE WHEN @GroupName IS NULL THEN 1
			ELSE
				CASE WHEN (@GroupName IN (SELECT GroupCredentials.GroupName 
								FROM   GroupCredentials
								WHERE  GroupCredentials.UserName = Credentials.UserName)) THEN
						1
					ELSE
						0
					END
			END)
	ORDER BY Credentials.UserName;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetCredentialsWithGroups]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetCredentialsWithGroups]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetCredentialsWithGroups]
	@UserName VARCHAR(36) = NULL	
AS
BEGIN
	SELECT
		Credentials.UserName,
		Credentials.Password,
		Credentials.FullName,
		Credentials.Description,
		GroupCredentials.GroupName
	FROM
		Credentials LEFT JOIN GroupCredentials
	ON
		Credentials.UserName = GroupCredentials.UserName
	WHERE
		Credentials.UserName = CASE WHEN @UserName IS NULL THEN Credentials.UserName ELSE @UserName END
	ORDER BY Credentials.UserName;	
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[UpdateFileStorageData]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[UpdateFileStorageData]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[UpdateFileStorageData]
	@OwnerId VARCHAR(36),
	@FilePath VARCHAR(100),
        @FileDataType SMALLINT,
	@FileSize INT 			= NULL,
	@Status SMALLINT,
        @StartTime datetime             = NULL,
        @FinishTime datetime            = NULL,
        @RemoteEndPoint VARCHAR(100)
AS
BEGIN
	UPDATE 
		dbo.FileStorageData
	SET
                FileDataType = @FileDataType,
		FileSize = CASE WHEN @FileSize IS NULL THEN FileSize ELSE @FileSize END,
		Status = @Status,
		StartTime = CASE WHEN @StartTime IS NULL THEN StartTime ELSE @StartTime END,
		FinishTime = CASE WHEN @FinishTime IS NULL THEN FinishTime ELSE @FinishTime END,
		RemoteEndPoint = CASE WHEN @RemoteEndPoint IS NULL THEN RemoteEndPoint ELSE @RemoteEndPoint END
	WHERE 
		FilePath = @FilePath AND OwnerId=@OwnerId;
	SELECT @@ROWCOUNT;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[UpdateFile]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[UpdateFile]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[UpdateFile] 
	@OwnerId VARCHAR(36),
	@FileName VARCHAR(1024),
	@FileType smallint,
	@ServerUri VARCHAR(50),
	@Ready BIT,
        @StorageBucketId VARCHAR(50) = NULL,
        @VirtualPath VARCHAR(1024) = NULL
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	-- [CV] NOTE: if we set NOCOUNT the stored procedure will
	--	      not return the number of rows that have been
	--	      updated.
	-- SET NOCOUNT ON;

    	-- Insert statements for procedure here
	UPDATE dbo.Files 
	SET
		dbo.Files.DefaultServerUri = @ServerUri,
		dbo.Files.Ready = @Ready,
		dbo.Files.StorageBucketId = @StorageBucketId,
		dbo.Files.VirtualPath = @VirtualPath
	WHERE 
		dbo.Files.OwnerId = @OwnerId 
	AND 
		dbo.Files.FileName = @FileName 
	AND 
		dbo.Files.FileType = @FileType
	;
	SELECT @@ROWCOUNT;
	 
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[UpdateApplication]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[UpdateApplication]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[UpdateApplication] 
	@ApplicationID VARCHAR(36), 
	@FinishedDateTime DATETIME = NULL,
	@State smallint
AS
BEGIN

	BEGIN TRANSACTION

	UPDATE 
		dbo.Applications 
	SET 
		FinishedDateTime=@FinishedDateTime,
		State = @State
	WHERE 
		Id=@ApplicationID;


	SELECT @@ROWCOUNT;

	COMMIT WORK;
		 
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[RemoveGroupPermission]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[RemoveGroupPermission]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[RemoveGroupPermission]
	@GroupName VARCHAR(36),
	@PermissionName VARCHAR(36)
AS
BEGIN
	DELETE FROM 
		GroupPermissions 
	WHERE 
		GroupPermissions.GroupName = @GroupName AND 
		GroupPermissions.PermissionName = @PermissionName;
	SELECT @@ROWCOUNT;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[RemoveGroupCredential]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[RemoveGroupCredential]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[RemoveGroupCredential] 
	@GroupName VARCHAR(36) = NULL,
	@UserName  VARCHAR(36) 
AS
BEGIN
	IF @GroupName IS NOT NULL
		DELETE FROM 
			GroupCredentials
		WHERE 
			GroupCredentials.GroupName = @GroupName AND 
			GroupCredentials.UserName = @UserName;  
		ELSE
			DELETE FROM 
				GroupCredentials
			WHERE 
				GroupCredentials.UserName = @UserName;      
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[RemoveFileStorageData]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[RemoveFileStorageData]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[RemoveFileStorageData]
	@FilePath VARCHAR(100) 		= NULL,
	@OwnerId VARCHAR(36) 		= NULL,
	@ApplicationId VARCHAR(36) 	= NULL
AS
BEGIN
	DELETE FROM 
		dbo.FileStorageData
	WHERE 
		FilePath = CASE WHEN @FilePath IS NULL THEN FilePath ELSE @FilePath END
	AND 
		OwnerId = CASE WHEN @OwnerId IS NULL THEN OwnerId ELSE @OwnerId END
	AND 
		ApplicationId = CASE WHEN @ApplicationId IS NULL THEN ApplicationId ELSE @ApplicationId END
	;

	SELECT @@ROWCOUNT;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetResourceViewByApplication]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetResourceViewByApplication]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetResourceViewByApplication] 
	-- Add the parameters for the stored procedure here
	@Application VARCHAR(36)
AS
BEGIN
	SELECT
		dbo.ResourceView.Resource,
		dbo.ResourceView.Application,
		dbo.ResourceView.ResourceCost,
		dbo.ResourceView.Consumption,
		dbo.ResourceView.CompletedTasks,
		dbo.ResourceView.FailedTasks,
		dbo.ResourceView.AbortedTasks,
		dbo.ResourceView.RejectedTasks

	from dbo.ResourceView
		
	WHERE 
		dbo.ResourceView.Application = @Application
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetApplication]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetApplication]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetApplication]
	@ApplicationID	VARCHAR(36) = NULL
AS
BEGIN
	SELECT 
		dbo.Applications.Id,
		dbo.Applications.DisplayName,
		dbo.Applications.UseFileTransfer,
		dbo.Applications.UserCredential,
		dbo.Applications.CreatedDateTime,
		dbo.Applications.FinishedDateTime,
		dbo.Applications.State,
		dbo.Applications.UserCredentialLength,
		dbo.Applications.StorageServerUri,
		dbo.Applications.ManagerUri,
		dbo.Applications.ManagerServiceName,
		dbo.Applications.Metadata
	FROM 
		dbo.Applications
	WHERE 
		dbo.Applications.Id = CASE WHEN @ApplicationID IS NULL THEN dbo.Applications.Id ELSE @ApplicationID END
	ORDER BY dbo.Applications.State;
END
' 
END
-- $$
/****** Object:  Table [dbo].[WorkUnits]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
SET ANSI_PADDING ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[WorkUnits]') AND type in (N'U'))
BEGIN
CREATE TABLE [dbo].[WorkUnits](
	[Id] [varchar](36) NOT NULL,
	[ApplicationId] [varchar](36) NOT NULL,
	[State] [smallint] NOT NULL,
	[ReservationId] [varchar](36) NULL,
	[NodeId] [varchar](36) NULL,
	[ResubmitMode] [smallint] NOT NULL,
	[SubmissionTime] [datetime] NOT NULL,
	[QueuedTime] [datetime] NULL,
	[ScheduleTime] [datetime] NULL,
	[CompletionTime] [datetime] NULL,
	[Name] [varchar](50) NOT NULL,
	[Preemptable] [bit] NOT NULL,
	[MaximumExecutionTime] [bigint] NOT NULL,
	[Priority] [smallint] NOT NULL,
	[Instance] [varbinary](max) NULL,
	[InstanceSize] [bigint] NULL,
 CONSTRAINT [PK_WorkUnits] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
END
-- $$
SET ANSI_PADDING OFF
-- $$
IF NOT EXISTS (SELECT * FROM ::fn_listextendedproperty(N'MS_Description' , N'SCHEMA',N'dbo', N'TABLE',N'WorkUnits', N'COLUMN',N'ResubmitMode'))
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'1 for AUTO, 2 for MANUAL (3 for INHERIT ....)' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'WorkUnits', @level2type=N'COLUMN',@level2name=N'ResubmitMode'
-- $$
/****** Object:  StoredProcedure [dbo].[WorkUnitHasFiles]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[WorkUnitHasFiles]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[WorkUnitHasFiles]
	@WorkUnitId VARCHAR(36), 
	@FileType SMALLINT 	= NULL
	
AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	-- SET NOCOUNT ON;

        -- Insert statements for procedure here
	SELECT 
		COUNT(*) 
	FROM 
		dbo.Files 
	WHERE 
		dbo.Files.OwnerId = @WorkUnitId AND
		dbo.Files.FileType = CASE WHEN @FileType IS NULL THEN dbo.Files.FileType ELSE @FileType END
	;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[UpdateWorkUnit]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[UpdateWorkUnit]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[UpdateWorkUnit]
	@WorkUnitId VARCHAR (36),
	@ReservationId VARCHAR(36) 	= NULL,
	@NodeId VARCHAR(36) 		= NULL,
	@State SMALLINT,
	@ResubmitMode SMALLINT 		= NULL,
	@SubmissionTime DATETIME 	= NULL,
	@QueuedTime     DATETIME    = NULL,
	@ScheduleTime DATETIME 		= NULL,
	@CompletionTime DATETIME 	= NULL,
	@Name VARCHAR(50) 		    = NULL,
    @Instance VARBINARY(MAX)    = NULL,
	@InstanceSize BIGINT        = NULL

AS
BEGIN
	UPDATE 
		dbo.WorkUnits 
	SET
		dbo.WorkUnits.State = @State,
		dbo.WorkUnits.ReservationId = @ReservationId,
		dbo.WorkUnits.NodeId = CASE WHEN @NodeId IS NULL THEN dbo.WorkUnits.NodeId ELSE @NodeId END,
		dbo.WorkUnits.ResubmitMode = CASE WHEN @ResubmitMode IS NULL THEN dbo.WorkUnits.ResubmitMode ELSE @ResubmitMode END,
		dbo.WorkUnits.SubmissionTime = CASE WHEN @SubmissionTime IS NULL THEN dbo.WorkUnits.SubmissionTime ELSE @SubmissionTime END,
		dbo.WorkUnits.QueuedTime = CASE WHEN @QueuedTime IS NULL THEN dbo.WorkUnits.QueuedTime ELSE @QueuedTime END,
		dbo.WorkUnits.ScheduleTime = CASE WHEN @ScheduleTime IS NULL THEN dbo.WorkUnits.ScheduleTime ELSE @ScheduleTime END,
		dbo.WorkUnits.CompletionTime = CASE WHEN @CompletionTime IS NULL THEN dbo.WorkUnits.CompletionTime ELSE @CompletionTime END,
		dbo.WorkUnits.Name = CASE WHEN @Name IS NULL THEN dbo.WorkUnits.Name ELSE @Name END,
        dbo.WorkUnits.Instance = CASE WHEN @Instance IS NULL THEN dbo.WorkUnits.Instance ELSE @Instance END,
		dbo.WorkUnits.InstanceSize = CASE WHEN @InstanceSize IS NULL THEN dbo.WorkUnits.InstanceSize ELSE @InstanceSize END
	WHERE 
		dbo.WorkUnits.Id = @WorkUnitId
	;
	SELECT @@ROWCOUNT;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[RemoveApplication]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[RemoveApplication]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[RemoveApplication]
	@ApplicationID	VARCHAR(36)
AS
BEGIN
	
	BEGIN TRANSACTION;

	DELETE FROM 
		dbo.WorkUnits
	WHERE
		dbo.WorkUnits.ApplicationId = @ApplicationID
	AND
		@ApplicationID IN 
		(
			SELECT 
				dbo.Applications.Id
			FROM 	
				dbo.Applications 
			WHERE 
				dbo.Applications.Id = @ApplicationID
		);
	
	DELETE FROM 
		dbo.Entities 
	WHERE
		dbo.Entities.Id = @ApplicationID
	AND
		@ApplicationID IN 
		(
			SELECT 
				dbo.Applications.Id
			FROM 	
				dbo.Applications 
			WHERE 
				dbo.Applications.Id = @ApplicationID
		);
		
	SELECT @@ROWCOUNT;
	COMMIT WORK;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetQueuedWorkUnits]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetQueuedWorkUnits]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetQueuedWorkUnits]
AS
BEGIN
    -- Insert statements for procedure here
       SELECT
			dbo.WorkUnits.Id,
			dbo.WorkUnits.ApplicationId,
			dbo.WorkUnits.State,
			dbo.WorkUnits.ReservationId,
			dbo.WorkUnits.NodeId,
			dbo.WorkUnits.ResubmitMode,
			dbo.WorkUnits.SubmissionTime,
			dbo.WorkUnits.QueuedTime,
			dbo.WorkUnits.ScheduleTime,
			dbo.WorkUnits.CompletionTime,
			dbo.WorkUnits.Name,
			dbo.WorkUnits.Preemptable,
			dbo.WorkUnits.MaximumExecutionTime,
			dbo.WorkUnits.Priority,
			dbo.WorkUnits.Instance,
			dbo.WorkUnits.InstanceSize		
		FROM 
			dbo.WorkUnits
		WHERE 
			dbo.WorkUnits.State = 5
		ORDER BY 
			dbo.WorkUnits.SubmissionTime;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetApplicationNodes]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetApplicationNodes]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetApplicationNodes] 
@ApplicationId VARCHAR(36)
AS
BEGIN
-- SET NOCOUNT ON added to prevent extra result sets from
-- interfering with SELECT statements.
SET NOCOUNT ON;

-- Insert statements for procedure here
SELECT DISTINCT NodeId FROM WorkUnits WHERE ApplicationId = @ApplicationId;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetWorkUnitStates]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetWorkUnitStates]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetWorkUnitStates] 
	-- Add the parameters for the stored procedure here
	@ApplicationId VARCHAR(36)
AS
BEGIN
	SELECT 
		Id, 
		State
	FROM 
		dbo.WorkUnits
	WHERE 
		ApplicationId = @ApplicationId
	;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetWorkUnitState]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetWorkUnitState]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetWorkUnitState] 
	-- Add the parameters for the stored procedure here
	@Id VARCHAR(36)
AS
BEGIN
	SELECT 
		State	
	FROM 
		WorkUnits
	WHERE 
		Id = @Id
	;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[GetWorkUnits]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[GetWorkUnits]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[GetWorkUnits]
	@ApplicationId	VARCHAR(36) 	= NULL,
	@WorkUnitState SMALLINT 	= NULL,
	@Id VARCHAR(36) 		= NULL,
	@NodeId VARCHAR(36) 		= NULL
AS
BEGIN
	IF @NodeId IS NULL 
	BEGIN
	SELECT 
			dbo.WorkUnits.Id,
			dbo.WorkUnits.ApplicationId,
			dbo.WorkUnits.State,
			dbo.WorkUnits.ReservationId,
			dbo.WorkUnits.NodeId,
			dbo.WorkUnits.ResubmitMode,
			dbo.WorkUnits.SubmissionTime,
			dbo.WorkUnits.QueuedTime,
			dbo.WorkUnits.ScheduleTime,
			dbo.WorkUnits.CompletionTime,
			dbo.WorkUnits.Name,
			dbo.WorkUnits.Preemptable,
			dbo.WorkUnits.MaximumExecutionTime,
			dbo.WorkUnits.Priority,
			dbo.WorkUnits.Instance,
			dbo.WorkUnits.InstanceSize
		FROM 
			dbo.WorkUnits
		WHERE 
			dbo.WorkUnits.ApplicationId  = CASE WHEN @ApplicationId IS NULL THEN  dbo.WorkUnits.ApplicationId ELSE @ApplicationId END
		AND
			dbo.WorkUnits.State = CASE WHEN @WorkUnitState IS NULL THEN dbo.WorkUnits.State ELSE @WorkUnitState END
		AND
			dbo.WorkUnits.Id  = CASE WHEN @Id IS NULL THEN  dbo.WorkUnits.Id ELSE @Id END
		ORDER BY 
			dbo.WorkUnits.Name;
	END
	ELSE
	BEGIN
	SELECT 
			dbo.WorkUnits.Id,
			dbo.WorkUnits.ApplicationId,
			dbo.WorkUnits.State,
			dbo.WorkUnits.ReservationId,
			dbo.WorkUnits.NodeId,
			dbo.WorkUnits.ResubmitMode,
			dbo.WorkUnits.SubmissionTime,
			dbo.WorkUnits.QueuedTime,
			dbo.WorkUnits.ScheduleTime,
			dbo.WorkUnits.CompletionTime,
			dbo.WorkUnits.Name,
			dbo.WorkUnits.Preemptable,
			dbo.WorkUnits.MaximumExecutionTime,
			dbo.WorkUnits.Priority,
			dbo.WorkUnits.Instance,
			dbo.WorkUnits.InstanceSize
		FROM 
			dbo.WorkUnits
		WHERE 
			dbo.WorkUnits.ApplicationId  = CASE WHEN @ApplicationId IS NULL THEN  dbo.WorkUnits.ApplicationId ELSE @ApplicationId END
		AND
			dbo.WorkUnits.State = CASE WHEN @WorkUnitState IS NULL THEN dbo.WorkUnits.State ELSE @WorkUnitState END
		AND
			dbo.WorkUnits.Id  = CASE WHEN @Id IS NULL THEN  dbo.WorkUnits.Id ELSE @Id END
		AND
			dbo.WorkUnits.NodeId  = CASE WHEN @NodeId IS NULL THEN  dbo.WorkUnits.NodeId ELSE @NodeId END
		ORDER BY 
			dbo.WorkUnits.Name;
	END
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[CleanApplicationStore]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[CleanApplicationStore]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[CleanApplicationStore]
AS
BEGIN
	DELETE FROM dbo.Files;
	DELETE FROM dbo.WorkUnits;
	DELETE FROM dbo.Applications;
	DELETE FROM dbo.Entities;
	DELETE FROM dbo.DynamicNodeInfos;
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[AddWorkUnit]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[AddWorkUnit]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[AddWorkUnit] 
	@Id VARCHAR(36),
	@ApplicationId VARCHAR(36),
	@State SMALLINT,
	@ReservationId VARCHAR(36) 	= NULL,
	@NodeId VARCHAR(36) 		= NULL,
	@ResubmitMode SMALLINT 		= 1,
	@SubmissionTime DATETIME,
	@QueuedTime DATETIME        = NULL,
	@ScheduleTime DATETIME 		= NULL,
	@CompletionTime DATETIME 	= NULL,
	@Name VARCHAR(50),
	@Preemptable bit = 0,
	@MaximumExecutionTime bigint,
	@Priority smallint,
	@Instance VARBINARY(MAX) = NULL,
	@InstanceSize BIGINT = 0
	
AS
BEGIN
	BEGIN TRANSACTION
		INSERT INTO dbo.Entities (Id) VALUES (@Id);

		INSERT INTO dbo.WorkUnits 
			(
				Id, 
				ApplicationId,
				[State], 
				ReservationId, 
				NodeId, 
				ResubmitMode,
				SubmissionTime,
				QueuedTime,
				ScheduleTime,
				CompletionTime,
				[Name],
				Preemptable,
				MaximumExecutionTime,
				Priority,
				Instance,
				InstanceSize
			)
		VALUES
			(
				@Id, 
				@ApplicationId, 
				@State, 
				@ReservationId, 
				@NodeId, 
				@ResubmitMode,
				@SubmissionTime,
				@QueuedTime,
				@ScheduleTime,
				@CompletionTime,
				@Name,
				@Preemptable,
				@MaximumExecutionTime,
				@Priority,
				@Instance,
				@InstanceSize
			);
		SELECT @@ROWCOUNT;
	COMMIT
END
' 
END
-- $$
/****** Object:  StoredProcedure [dbo].[CleanStore]    Script Date: 08/03/2010 13:07:45 ******/
SET ANSI_NULLS ON
-- $$
SET QUOTED_IDENTIFIER ON
-- $$
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[CleanStore]') AND type in (N'P', N'PC'))
BEGIN
EXEC dbo.sp_executesql @statement = N'CREATE PROCEDURE [dbo].[CleanStore]
AS
BEGIN
    /*
	DELETE FROM dbo.Files;
	DELETE FROM dbo.WorkUnits;
	DELETE FROM dbo.Applications;
	DELETE FROM dbo.Entities;
	DELETE FROM dbo.ApplicationStorageData;
	DELETE FROM dbo.DynamicNodeInfos;
	DELETE FROM dbo.FileStorageData;
	DELETE FROM dbo.Credentials;
    */

	EXEC dbo.CleanReportingStore;
	EXEC dbo.CleanAccountingStore;
	EXEC dbo.CleanFileStore;
	EXEC dbo.CleanCredentialStore;
	EXEC dbo.CleanApplicationStore;

END
' 
END
-- $$
/****** Object:  Default [DF_Applications_UseFileTransfer]    Script Date: 08/03/2010 13:07:45 ******/
IF Not EXISTS (SELECT * FROM sys.default_constraints WHERE object_id = OBJECT_ID(N'[dbo].[DF_Applications_UseFileTransfer]') AND parent_object_id = OBJECT_ID(N'[dbo].[Applications]'))
Begin
IF NOT EXISTS (SELECT * FROM dbo.sysobjects WHERE id = OBJECT_ID(N'[DF_Applications_UseFileTransfer]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[Applications] ADD  CONSTRAINT [DF_Applications_UseFileTransfer]  DEFAULT ((1)) FOR [UseFileTransfer]
END


End
-- $$
/****** Object:  Default [DF_Files_Ready]    Script Date: 08/03/2010 13:07:45 ******/
IF Not EXISTS (SELECT * FROM sys.default_constraints WHERE object_id = OBJECT_ID(N'[dbo].[DF_Files_Ready]') AND parent_object_id = OBJECT_ID(N'[dbo].[Files]'))
Begin
IF NOT EXISTS (SELECT * FROM dbo.sysobjects WHERE id = OBJECT_ID(N'[DF_Files_Ready]') AND type = 'D')
BEGIN
ALTER TABLE [dbo].[Files] ADD  CONSTRAINT [DF_Files_Ready]  DEFAULT ((0)) FOR [Ready]
END


End
-- $$
/****** Object:  ForeignKey [FK_Applications_Entities]    Script Date: 08/03/2010 13:07:45 ******/
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_Applications_Entities]') AND parent_object_id = OBJECT_ID(N'[dbo].[Applications]'))
ALTER TABLE [dbo].[Applications]  WITH CHECK ADD  CONSTRAINT [FK_Applications_Entities] FOREIGN KEY([Id])
REFERENCES [dbo].[Entities] ([Id])
ON UPDATE CASCADE
ON DELETE CASCADE
-- $$
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_Applications_Entities]') AND parent_object_id = OBJECT_ID(N'[dbo].[Applications]'))
ALTER TABLE [dbo].[Applications] CHECK CONSTRAINT [FK_Applications_Entities]
-- $$
/****** Object:  ForeignKey [FK_Files_Entities]    Script Date: 08/03/2010 13:07:45 ******/
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_Files_Entities]') AND parent_object_id = OBJECT_ID(N'[dbo].[Files]'))
ALTER TABLE [dbo].[Files]  WITH CHECK ADD  CONSTRAINT [FK_Files_Entities] FOREIGN KEY([OwnerId])
REFERENCES [dbo].[Entities] ([Id])
ON UPDATE CASCADE
ON DELETE CASCADE
-- $$
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_Files_Entities]') AND parent_object_id = OBJECT_ID(N'[dbo].[Files]'))
ALTER TABLE [dbo].[Files] CHECK CONSTRAINT [FK_Files_Entities]
-- $$
/****** Object:  ForeignKey [FK_FileStorageData_ApplicationStorageData]    Script Date: 08/03/2010 13:07:45 ******/
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_FileStorageData_ApplicationStorageData]') AND parent_object_id = OBJECT_ID(N'[dbo].[FileStorageData]'))
ALTER TABLE [dbo].[FileStorageData]  WITH CHECK ADD  CONSTRAINT [FK_FileStorageData_ApplicationStorageData] FOREIGN KEY([ApplicationId])
REFERENCES [dbo].[ApplicationStorageData] ([ApplicationId])
ON UPDATE CASCADE
ON DELETE CASCADE
-- $$
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_FileStorageData_ApplicationStorageData]') AND parent_object_id = OBJECT_ID(N'[dbo].[FileStorageData]'))
ALTER TABLE [dbo].[FileStorageData] CHECK CONSTRAINT [FK_FileStorageData_ApplicationStorageData]
-- $$
/****** Object:  ForeignKey [FK_GroupCredentials_Credentials]    Script Date: 08/03/2010 13:07:45 ******/
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_GroupCredentials_Credentials]') AND parent_object_id = OBJECT_ID(N'[dbo].[GroupCredentials]'))
ALTER TABLE [dbo].[GroupCredentials]  WITH CHECK ADD  CONSTRAINT [FK_GroupCredentials_Credentials] FOREIGN KEY([UserName])
REFERENCES [dbo].[Credentials] ([UserName])
ON UPDATE CASCADE
ON DELETE CASCADE
-- $$
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_GroupCredentials_Credentials]') AND parent_object_id = OBJECT_ID(N'[dbo].[GroupCredentials]'))
ALTER TABLE [dbo].[GroupCredentials] CHECK CONSTRAINT [FK_GroupCredentials_Credentials]
-- $$
/****** Object:  ForeignKey [FK_GroupCredentials_Groups]    Script Date: 08/03/2010 13:07:45 ******/
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_GroupCredentials_Groups]') AND parent_object_id = OBJECT_ID(N'[dbo].[GroupCredentials]'))
ALTER TABLE [dbo].[GroupCredentials]  WITH CHECK ADD  CONSTRAINT [FK_GroupCredentials_Groups] FOREIGN KEY([GroupName])
REFERENCES [dbo].[Groups] ([GroupName])
-- $$
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_GroupCredentials_Groups]') AND parent_object_id = OBJECT_ID(N'[dbo].[GroupCredentials]'))
ALTER TABLE [dbo].[GroupCredentials] CHECK CONSTRAINT [FK_GroupCredentials_Groups]
-- $$
/****** Object:  ForeignKey [FK_GroupPermissions_Groups]    Script Date: 08/03/2010 13:07:45 ******/
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_GroupPermissions_Groups]') AND parent_object_id = OBJECT_ID(N'[dbo].[GroupPermissions]'))
ALTER TABLE [dbo].[GroupPermissions]  WITH CHECK ADD  CONSTRAINT [FK_GroupPermissions_Groups] FOREIGN KEY([GroupName])
REFERENCES [dbo].[Groups] ([GroupName])
-- $$
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_GroupPermissions_Groups]') AND parent_object_id = OBJECT_ID(N'[dbo].[GroupPermissions]'))
ALTER TABLE [dbo].[GroupPermissions] CHECK CONSTRAINT [FK_GroupPermissions_Groups]
-- $$
/****** Object:  ForeignKey [FK_ResourceView_ApplicationView]    Script Date: 08/03/2010 13:07:45 ******/
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_ResourceView_ApplicationView]') AND parent_object_id = OBJECT_ID(N'[dbo].[ResourceView]'))
ALTER TABLE [dbo].[ResourceView]  WITH CHECK ADD  CONSTRAINT [FK_ResourceView_ApplicationView] FOREIGN KEY([Application])
REFERENCES [dbo].[ApplicationView] ([Id])
ON DELETE CASCADE
-- $$
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_ResourceView_ApplicationView]') AND parent_object_id = OBJECT_ID(N'[dbo].[ResourceView]'))
ALTER TABLE [dbo].[ResourceView] CHECK CONSTRAINT [FK_ResourceView_ApplicationView]
-- $$
/****** Object:  ForeignKey [FK_WorkUnits_Applications]    Script Date: 08/03/2010 13:07:45 ******/
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_WorkUnits_Applications]') AND parent_object_id = OBJECT_ID(N'[dbo].[WorkUnits]'))
ALTER TABLE [dbo].[WorkUnits]  WITH CHECK ADD  CONSTRAINT [FK_WorkUnits_Applications] FOREIGN KEY([ApplicationId])
REFERENCES [dbo].[Applications] ([Id])
-- $$
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_WorkUnits_Applications]') AND parent_object_id = OBJECT_ID(N'[dbo].[WorkUnits]'))
ALTER TABLE [dbo].[WorkUnits] CHECK CONSTRAINT [FK_WorkUnits_Applications]
-- $$
/****** Object:  ForeignKey [FK_WorkUnits_Entities]    Script Date: 08/03/2010 13:07:45 ******/
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_WorkUnits_Entities]') AND parent_object_id = OBJECT_ID(N'[dbo].[WorkUnits]'))
ALTER TABLE [dbo].[WorkUnits]  WITH CHECK ADD  CONSTRAINT [FK_WorkUnits_Entities] FOREIGN KEY([Id])
REFERENCES [dbo].[Entities] ([Id])
ON UPDATE CASCADE
ON DELETE CASCADE
-- $$
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_WorkUnits_Entities]') AND parent_object_id = OBJECT_ID(N'[dbo].[WorkUnits]'))
ALTER TABLE [dbo].[WorkUnits] CHECK CONSTRAINT [FK_WorkUnits_Entities]
-- $$
/****** Object:  ForeignKey [FK_WorkUnits_WorkUnitStates]    Script Date: 08/03/2010 13:07:45 ******/
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_WorkUnits_WorkUnitStates]') AND parent_object_id = OBJECT_ID(N'[dbo].[WorkUnits]'))
ALTER TABLE [dbo].[WorkUnits]  WITH CHECK ADD  CONSTRAINT [FK_WorkUnits_WorkUnitStates] FOREIGN KEY([State])
REFERENCES [dbo].[WorkUnitStates] ([Id])
-- $$
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_WorkUnits_WorkUnitStates]') AND parent_object_id = OBJECT_ID(N'[dbo].[WorkUnits]'))
ALTER TABLE [dbo].[WorkUnits] CHECK CONSTRAINT [FK_WorkUnits_WorkUnitStates]
-- $$
/****** Object:  ForeignKey [FK_WorkUnitView_ApplicationView]    Script Date: 08/03/2010 13:07:45 ******/
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_WorkUnitView_ApplicationView]') AND parent_object_id = OBJECT_ID(N'[dbo].[WorkUnitView]'))
ALTER TABLE [dbo].[WorkUnitView]  WITH CHECK ADD  CONSTRAINT [FK_WorkUnitView_ApplicationView] FOREIGN KEY([Application])
REFERENCES [dbo].[ApplicationView] ([Id])
ON DELETE CASCADE
-- $$
IF  EXISTS (SELECT * FROM sys.foreign_keys WHERE object_id = OBJECT_ID(N'[dbo].[FK_WorkUnitView_ApplicationView]') AND parent_object_id = OBJECT_ID(N'[dbo].[WorkUnitView]'))
ALTER TABLE [dbo].[WorkUnitView] CHECK CONSTRAINT [FK_WorkUnitView_ApplicationView]
-- $$
/****** Inserts default states into the database ******/
BEGIN TRY
INSERT [dbo].[WorkUnitStates] ([Id], [StateName], [Description]) VALUES (0, N'Unstarted', N'Initial State of the WorkUnit.')
INSERT [dbo].[WorkUnitStates] ([Id], [StateName], [Description]) VALUES (1, N'Running', N'The WorkUnit is being executed on some executor node.')
INSERT [dbo].[WorkUnitStates] ([Id], [StateName], [Description]) VALUES (2, N'Stopped', N'The WorkUnit has been stopped.')
INSERT [dbo].[WorkUnitStates] ([Id], [StateName], [Description]) VALUES (3, N'Suspended', N'The WorkUnit has been suspended from execution.')
INSERT [dbo].[WorkUnitStates] ([Id], [StateName], [Description]) VALUES (4, N'Started', N'The WorkUnit has been started.')
INSERT [dbo].[WorkUnitStates] ([Id], [StateName], [Description]) VALUES (5, N'Queued', N'The WorkUnit has been queued into the system.')
INSERT [dbo].[WorkUnitStates] ([Id], [StateName], [Description]) VALUES (6, N'Failed', N'The WorkUnit has failed execution on the executor node.')
INSERT [dbo].[WorkUnitStates] ([Id], [StateName], [Description]) VALUES (7, N'Rejected', N'The WorkUnit has been rejected (reservation).')
INSERT [dbo].[WorkUnitStates] ([Id], [StateName], [Description]) VALUES (8, N'StagingIn', N'The WorkUnit is staging in.')
INSERT [dbo].[WorkUnitStates] ([Id], [StateName], [Description]) VALUES (9, N'StagingOut', N'The WorkUnit is staging out.')
INSERT [dbo].[WorkUnitStates] ([Id], [StateName], [Description]) VALUES (10, N'Aborted', N'The WorkUnit has been aborted by the user.')
INSERT [dbo].[WorkUnitStates] ([Id], [StateName], [Description]) VALUES (11, N'Completed', N'The WorkUnit has completed its execution and eventually all the files downloaded.')
INSERT [dbo].[WorkUnitStates] ([Id], [StateName], [Description]) VALUES (12, N'Rescheduled', N'The WorkUnit has failed previously because of permission or other node failure, and rescheduled.')
INSERT [dbo].[WorkUnitStates] ([Id], [StateName], [Description]) VALUES (13, N'Persisted', N'The WorkUnit has been put into the historical state, which can not be changed any longer.')
END TRY
BEGIN CATCH
END CATCH
-- $$