-- MySQL dump 10.13  Distrib 5.1.30, for Win32 (ia32)
--
-- Host: localhost    Database: Aneka
-- ------------------------------------------------------
-- Server version	5.1.30-community


--
-- Table structure for table `Credentials`
--
CREATE TABLE IF NOT EXISTS `Credentials` 
(
  `UserName` VARCHAR(36) NOT NULL,
  `Password` VARCHAR(36) NOT NULL,
  `FullName` VARCHAR(100) DEFAULT NULL,
  `Description` VARCHAR(200) DEFAULT NULL,   
  PRIMARY KEY (`UserName`)
)
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$


--
-- Table structure for table `DynamicNodeInfos`
--
CREATE TABLE IF NOT EXISTS `DynamicNodeInfos` 
(
  `NodeId` VARCHAR(36) NOT NULL,
  `Name` VARCHAR (200) NULL,
  `DoneWorkUnits` INT(11) NOT NULL,
  `FailedWorkUnits` INT(11) NOT NULL,
  `ActiveWorkUnits` INT(11) NOT NULL,
  `QueuedWorkUnits` INT(11) NOT NULL,
  `Quarantine` BIT(1) DEFAULT 0,
  PRIMARY KEY (`NodeId`)
) 
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$


--
-- Table structure for table `Entities`
--
CREATE TABLE IF NOT EXISTS `Entities` 
(
  `Id` varchar(36) NOT NULL,
  PRIMARY KEY (`Id`)
) 
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$


--
-- Table structure for table `Applications`
--
CREATE TABLE IF NOT EXISTS `Applications` 
(
  `Id` varchar(36) NOT NULL,
  `DisplayName` varchar(36) NOT NULL,
  `UseFileTransfer` bit(1) NOT NULL DEFAULT 0,
  `UserCredential` longblob,
  `CreatedDateTime` datetime DEFAULT NULL,
  `FinishedDateTime` datetime DEFAULT NULL,
  `State` smallint(6) NOT NULL,
  `UserCredentialLength` bigint(20) DEFAULT NULL,
  `StorageServerUri` varchar(100) DEFAULT NULL,
  `ManagerUri` varchar(100) DEFAULT NULL,
  `ManagerServiceName` varchar(50) DEFAULT NULL,
  `Metadata` longblob DEFAULT NULL,
  PRIMARY KEY (`Id`),
  CONSTRAINT `FK_Applications_Entities` FOREIGN KEY (`Id`) REFERENCES `Entities` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) 
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$


--
-- Table structure for table `ApplicationView`
--
CREATE TABLE IF NOT EXISTS `ApplicationView` 
(
  `Id` varchar(36) NOT NULL,
  `UserId` varchar(50) NOT NULL,
  `Description` varchar(255) NOT NULL,
  `StartTime` datetime NOT NULL,
  `FinishTime` datetime NOT NULL,
  `AvgCompletionTime` bigint NOT NULL,
  `AvgStageOutTime` bigint NOT NULL,
  `AvgWaitingTime` bigint NOT NULL,
  `EstimatedCompletionTime` bigint NOT NULL,
  `Total` smallint NOT NULL,
  `Completed` smallint NOT NULL,
  `Failed` smallint NOT NULL,
  `Aborted` smallint NOT NULL,
  `Queued` smallint NOT NULL,
  `Running` smallint NOT NULL,
  `StagingIn` smallint NOT NULL,
  `StagingOut` smallint NOT NULL,
  `Unsubmitted` smallint NOT NULL,
  `Rejected` smallint NOT NULL,
  `Unknown` smallint NOT NULL,
  `Resources` smallint NOT NULL,
  `Cost` decimal(14, 4) NOT NULL,
  `MasterService` varchar(50) NOT NULL,
  PRIMARY KEY (`Id`)
) 
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$


--
-- Table structure for table `Files`
--
CREATE TABLE IF NOT EXISTS `Files` 
(
  `FileType` smallint(6) NOT NULL,
  `FileName` varchar(700) NOT NULL,
  `OwnerId` varchar(36) NOT NULL DEFAULT '',
  `DefaultServerUri` varchar(50) DEFAULT NULL,
  `Attributes` smallint NOT NULL,
  `Ready` bit(1) NOT NULL DEFAULT 0,
  `StorageBucketId` varchar(50) NULL,
  `VirtualPath` varchar(1024) NULL,
  PRIMARY KEY (`FileType`,`FileName`,`OwnerId`),
  CONSTRAINT `FK_Files_Entities` FOREIGN KEY (`OwnerId`) REFERENCES `Entities` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) 
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$


--
-- Table structure for table `Groups`
--
CREATE TABLE IF NOT EXISTS `Groups` 
(
  `GroupName` VARCHAR(36) NOT NULL,
  PRIMARY KEY (`GroupName`)
) 
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$


--
-- Table structure for table 'GroupCredentials'
--
CREATE TABLE IF NOT EXISTS `GroupCredentials` 
(
  `GroupName` VARCHAR(36) NOT NULL,
  `UserName` VARCHAR(36) NOT NULL,
  PRIMARY KEY (`GroupName`, `UserName`),
  CONSTRAINT `FK_GroupCredentials_Groups` FOREIGN KEY (`GroupName`) REFERENCES `Groups` (`GroupName`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_GroupCredentials_Credentials` FOREIGN KEY (`UserName`) REFERENCES `Credentials` (`UserName`) ON DELETE CASCADE ON UPDATE CASCADE
) 
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$


--
-- Table structure for table `GroupPermissions`
--
CREATE TABLE IF NOT EXISTS `GroupPermissions` 
(
  `GroupName` VARCHAR(36) NOT NULL,
  `PermissionName` VARCHAR(36) NOT NULL,
  PRIMARY KEY (`GroupName`, `PermissionName`),
  CONSTRAINT `FK_GroupPermissions_Groups` FOREIGN KEY (`GroupName`) REFERENCES `Groups` (`GroupName`) ON DELETE CASCADE ON UPDATE CASCADE
) 
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$


--
-- Table structure for table `WorkUnitStates`
--
CREATE TABLE IF NOT EXISTS `WorkUnitStates` 
(
  `Id` smallint(6) NOT NULL,
  `StateName` varchar(20) NOT NULL,
  `Description` varchar(255) NOT NULL,
  PRIMARY KEY (`Id`)
) 
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$


--
-- Table structure for table `WorkUnits`
--
CREATE TABLE IF NOT EXISTS `WorkUnits` 
(
  `Id` varchar(36) NOT NULL,
  `ApplicationId` varchar(36) NOT NULL,
  `State` smallint(6) NOT NULL,
  `ReservationId` varchar(36) DEFAULT NULL,
  `NodeId` varchar(36) DEFAULT NULL,
  `ResubmitMode` smallint(6) NOT NULL,
  `SubmissionTime` datetime NOT NULL,
  `QueuedTime` datetime DEFAULT NULL,
  `ScheduleTime` datetime DEFAULT NULL,
  `CompletionTime` datetime DEFAULT NULL,
  `Name` varchar(50) NOT NULL,
  `Preemptable` bit(1) NOT NULL,
  `MaximumExecutionTime` bigint(20) NOT NULL,
  `Priority` smallint(6) NOT NULL,
  `Instance` longblob NOT NULL,
  `InstanceSize` bigint(20) NOT NULL,
  PRIMARY KEY (`Id`),
  CONSTRAINT `FK_WorkUnits_Entities` FOREIGN KEY (`Id`) REFERENCES `Entities` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_WorkUnits_WorkUnitStates` FOREIGN KEY (`State`) REFERENCES `WorkUnitStates` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_WorkUnits_Applications` FOREIGN KEY(`ApplicationId`) REFERENCES `Applications` (`Id`) ON UPDATE CASCADE ON DELETE CASCADE
) 
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$


--
-- Table structure for table `ApplicationStorageData`
--
CREATE TABLE IF NOT EXISTS `ApplicationStorageData` 
(
  `ApplicationId` varchar(36) NOT NULL,
  `UserId` varchar(36) NOT NULL,
  `ServiceName` varchar(50) NOT NULL,
  `ServiceUri` varchar(50) NOT NULL,
  PRIMARY KEY (`ApplicationId`)
)
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$


--
-- Table structure for table `FileStorageData`
--
CREATE TABLE IF NOT EXISTS `FileStorageData` 
(
  `OwnerId` varchar(36) NOT NULL,
  `FilePath` varchar(100) NOT NULL,
  `FileDataType` smallint(6) NOT NULL,
  `FileSize` int(11) NOT NULL,
  `Status` smallint(6) NOT NULL,
  `ApplicationId` varchar(36) NOT NULL,
  `StartTime` datetime DEFAULT NULL,
  `FinishTime` datetime DEFAULT NULL,
  `RemoteEndPoint` varchar(100) NOT NULL,
  PRIMARY KEY (`OwnerId`,`FilePath`),
  CONSTRAINT `FK_ApplicationStorageData_FileStorageData` FOREIGN KEY (`ApplicationId`) REFERENCES `ApplicationStorageData` (`ApplicationId`) ON DELETE CASCADE ON UPDATE CASCADE
)
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$


--
-- Table structure for table `ResourceView`
--
CREATE TABLE IF NOT EXISTS `ResourceView` 
(
  `Resource` varchar(255) NOT NULL,
  `Application` varchar(36) NOT NULL,
  `ResourceCost` decimal(14, 4) NOT NULL,
  `Consumption` float NOT NULL,
  `CompletedTasks` smallint NOT NULL,
  `FailedTasks` smallint NOT NULL,
  `AbortedTasks` smallint NOT NULL,
  `RejectedTasks` smallint NOT NULL,
  PRIMARY KEY (`Resource`, `Application`),
  CONSTRAINT `FK_ResourceView_ApplicationView` FOREIGN KEY (`Application`) REFERENCES `ApplicationView` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) 
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$


--
-- Table structure for table `WorkUnitView`
--
CREATE TABLE IF NOT EXISTS `WorkUnitView` 
(
  `Id` varchar(36) NOT NULL,
  `Application` varchar(36) NOT NULL,
  `Description` varchar(255) NOT NULL,
  `Name` varchar(255) NOT NULL,
  `SubmittedNode` varchar(255) NULL,
  `Status` varchar(32) NOT NULL,
  `SubmitTime` datetime NOT NULL,
  `ScheduleTime` datetime NULL,
  `CompleteTime` datetime NULL,
  PRIMARY KEY (`Id`),
  CONSTRAINT `FK_WorkUnitView_ApplicationView` FOREIGN KEY (`Application`) REFERENCES `ApplicationView` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) 
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$


--
-- Table structure for table `ReportData`
--
CREATE TABLE IF NOT EXISTS `ReportData` 
(
  `Id` bigint AUTO_INCREMENT NOT NULL,   
  `Node` varchar(200) NOT NULL,
  `ServiceName` varchar(200) NOT NULL,
  `Date` bigint NOT NULL,
  `Type` varchar(200) NOT NULL,
  `Format` tinyint NOT NULL,
  `BinaryData` longblob NULL,
  `TextData` varchar(64000) NULL,
  PRIMARY KEY (`Id`)
) 
ENGINE=InnoDB DEFAULT CHARSET=latin1;
-- $$

--
-- Dumping data for table `WorkUnitStates`
--

LOCK TABLES `WorkUnitStates` WRITE;
-- $$
INSERT IGNORE INTO `WorkUnitStates`
VALUES
	(0,'Unstarted','Initial State of the WorkUnit.'),
	(1,'Running','The WorkUnit is being executed on some executor node.'),
	(2,'Stopped','The WorkUnit has been stopped.'),
	(3,'Suspended','The WorkUnit has been suspended from execution.'),
	(4,'Started','The WorkUnit has been started.'),
	(5,'Queued','The WorkUnit has been queued into the system.'),
	(6,'Failed','The WorkUnit has failed execution on the executor node.'),
	(7,'Rejected','The WorkUnit has been rejected (reservation).'),
	(8,'StagingIn','The WorkUnit is staging in.'),
	(9,'StagingOut','The WorkUnit is staging out.'),
	(10,'Aborted','The WorkUnit has been aborted by the user.'),
	(11,'Completed','The WorkUnit has completed its execution and eventually all the files downloaded.'),
	(12,'ReScheduled','The WorkUnit has failed previously because of permission or other node failure, and rescheduled.'),
	(13,'Persisted','The WorkUnit has been put into the historical state, which can not be changed any longer.');
-- $$
UNLOCK TABLES;
-- $$

--
-- The stored routines follow
--

DROP PROCEDURE IF EXISTS `AddApplicationView`;
-- $$


CREATE PROCEDURE `AddApplicationView`
(
   Id VARCHAR(36),
   UserId VARCHAR(50),
   Description VARCHAR(255),
   StartTime DATETIME,
   FinishTime DATETIME,
   AvgCompletionTime BIGINT,
   AvgStageOutTime BIGINT,
   AvgWaitingTime BIGINT,
   EstimatedCompletionTime BIGINT,
   Total SMALLINT,
   Completed SMALLINT,
   Failed SMALLINT,
   Aborted SMALLINT,
   Queued SMALLINT,
   Running SMALLINT,
   StagingIn SMALLINT,
   StagingOut SMALLINT,
   Unsubmitted SMALLINT,
   Rejected SMALLINT,
   Unknown SMALLINT,
   Resources SMALLINT,
   Cost decimal(14,4),
   MasterService VARCHAR(255)
)
SQL SECURITY DEFINER
BEGIN
  INSERT INTO ApplicationView 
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
   );
   SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `AddCredential`;
-- $$


CREATE PROCEDURE `AddCredential`
(
  UserName VARCHAR(36),
  Password VARCHAR(36),
  FullName VARCHAR(100),
  Description VARCHAR(200)
)
SQL SECURITY DEFINER
BEGIN
  INSERT INTO Credentials 
    (
      UserName,
      Password,
      FullName,
      Description
    )
  VALUES
   (
      UserName,
      Password,
      FullName,
      Description   
   );
   SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `AddDynamicNodeInfo`;
-- $$


CREATE PROCEDURE `AddDynamicNodeInfo`
(
  NodeId VARCHAR(36),
  Name VARCHAR(200),
  DoneWorkUnits INT,
  FailedWorkUnits INT,
  QueuedWorkUnits INT,
  ActiveWorkUnits INT,
  Quarantine BIT(1)
)
SQL SECURITY DEFINER
BEGIN
  INSERT INTO DynamicNodeInfos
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
      NodeId,
      Name,
      DoneWorkUnits,
      FailedWorkUnits,
      QueuedWorkUnits,
      ActiveWorkUnits,
      Quarantine
    );
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `AddFile`;
-- $$


CREATE PROCEDURE `AddFile`
(
  FileName VARCHAR(1024),
  FileType SMALLINT,
  OwnerId VARCHAR(36),
  Attributes SMALLINT,
  Ready BIT(1),
  DefaultServerUri VARCHAR(50),
  StorageBucketId VARCHAR(50),
  VirtualPath VARCHAR(1024)
)
SQL SECURITY DEFINER
BEGIN
  -- SET NOCOUNT ON added to prevent extra result sets from
  -- interfering with SELECT statements.
  -- NOT SUPPORTED
  -- SET NOCOUNT ON;

  INSERT INTO Files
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
      DefaultServerUri,
      FileName,
      OwnerId,
      FileType,
      Attributes,
      Ready,
      StorageBucketId,
      VirtualPath
    );
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `AddFileStorageData`;
-- $$


CREATE PROCEDURE `AddFileStorageData`
(
  OwnerId VARCHAR(36),
  FilePath VARCHAR(100),
  FileDataType SMALLINT,
  FileSize INT,
  Status SMALLINT,
  ApplicationId VARCHAR(36),
  StartTime DATETIME,
  FinishTime DATETIME,
  RemoteEndPoint VARCHAR(100)
)
SQL SECURITY DEFINER
BEGIN
  INSERT INTO FileStorageData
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
  ;
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `AddGroup`;
-- $$


CREATE PROCEDURE `AddGroup`
(
  GroupName VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  INSERT INTO Groups
    (
      GroupName
    )
  VALUES
    (
      GroupName
    );
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `AddGroupCredential`;
-- $$


CREATE PROCEDURE `AddGroupCredential`
(
  GroupName VARCHAR(36),
  UserName  VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  INSERT IGNORE INTO GroupCredentials
    (
      GroupName,
      UserName
    )
  VALUES
    (
      GroupName,
      UserName
    );
END
-- $$


DROP PROCEDURE IF EXISTS `AddGroupPermission`;
-- $$


CREATE PROCEDURE `AddGroupPermission`
(
  GroupName VARCHAR(36),
  PermissionName VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  INSERT IGNORE INTO GroupPermissions
    (
      GroupName,
      PermissionName
    )
  VALUES
    (
      GroupName,
      PermissionName
    );
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `AddApplicationStorageData`;
-- $$


CREATE PROCEDURE `AddApplicationStorageData`
(
  ApplicationId VARCHAR(36),
  UserId  VARCHAR(36),
  ServiceUri VARCHAR(50),
  ServiceName VARCHAR(50)
)
SQL SECURITY DEFINER
BEGIN
  INSERT INTO ApplicationStorageData
    (
      ApplicationId,
      UserId,
      ServiceUri,
      ServiceName
    )
  VALUES
    (
      ApplicationId,
      UserId,
      ServiceUri,
      ServiceName
    )
  ;
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `AddResourceView`;
-- $$


CREATE PROCEDURE `AddResourceView`
(
   Resource VARCHAR(255),
   Application VARCHAR(36),
   ResourceCost DECIMAL(18,0),
   Consumption FLOAT,
   CompletedTasks SMALLINT,
   FailedTasks SMALLINT,
   AbortedTasks SMALLINT,
   RejectedTasks SMALLINT
)
SQL SECURITY DEFINER
BEGIN
  INSERT INTO ResourceView
    (
       Resource,
       Application,
       ResourceCost,
       Consumption,
       CompletedTasks,
       FailedTasks,
       AbortedTasks,
       RejectedTasks
    )
  VALUES
    (
       Resource,
       Application,
       ResourceCost,
       Consumption,
       CompletedTasks,
       FailedTasks,
       AbortedTasks,
       RejectedTasks
    );
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `AddWorkUnit`;
-- $$


CREATE PROCEDURE `AddWorkUnit`
(
  Id VARCHAR(36),
  ApplicationId VARCHAR(36),
  Name VARCHAR(50),
  State SMALLINT,
  ReservationId VARCHAR(36), 
  NodeId VARCHAR(36),
  ResubmitMode SMALLINT,
  SubmissionTime DATETIME,
  QueuedTime DATETIME,   
  ScheduleTime DATETIME,
  CompletionTime DATETIME,
  Preemptable bit,
  MaximumExecutionTime bigint,
  Priority smallint,
  Instance longblob,
  InstanceSize bigint
)
SQL SECURITY DEFINER
BEGIN
  START TRANSACTION;
    INSERT INTO Entities(Id) VALUES (Id);
    INSERT INTO WorkUnits
      (
        Id,
        ApplicationId,
        State,
        ReservationId,
        NodeId,
        ResubmitMode,
        SubmissionTime,
        QueuedTime,
        ScheduleTime,
        CompletionTime,
        Name,
	Preemptable,
	MaximumExecutionTime,
	Priority,
	Instance,
	InstanceSize
      )
    VALUES
      (
        Id,
        ApplicationId,
        State,
        ReservationId,
        NodeId,
        ResubmitMode,
        SubmissionTime,
        QueuedTime,
        ScheduleTime,
        CompletionTime,
        Name,
	Preemptable,
	MaximumExecutionTime,
	Priority,
	Instance,
	InstanceSize
      )
    ;
    SELECT ROW_COUNT();
  COMMIT;
END
-- $$


DROP PROCEDURE IF EXISTS `AddWorkUnitView`;
-- $$


CREATE PROCEDURE `AddWorkUnitView`
(
   Id VARCHAR(36),
   Application VARCHAR(36),
   Description VARCHAR(255),
   Name VARCHAR(255),
   SubmittedNode VARCHAR(255),
   Status VARCHAR(32),
   SubmitTime DATETIME,
   ScheduleTime DATETIME,
   CompleteTime DATETIME
)
SQL SECURITY DEFINER
BEGIN
  INSERT INTO WorkUnitView
    (
      Id,
      Application,
      Description,
      Name,
      SubmittedNode,
      Status,
      SubmitTime,
      ScheduleTime,
      CompleteTime
    )
  VALUES
    (
      Id,
      Application,
      Description,
      Name,
      SubmittedNode,
      Status,
      SubmitTime,
      ScheduleTime,
      CompleteTime
    );
  SELECT ROW_COUNT();
END
-- $$



DROP PROCEDURE IF EXISTS `CleanApplicationStore`;
-- $$


CREATE PROCEDURE `CleanApplicationStore`()
SQL SECURITY DEFINER
BEGIN
  DELETE FROM Files;
  DELETE FROM WorkUnits;
  DELETE FROM Applications;
  DELETE FROM Entities;
  DELETE FROM DynamicNodeInfos;
END
-- $$


DROP PROCEDURE IF EXISTS `CleanCredentialStore`;
-- $$


CREATE PROCEDURE `CleanCredentialStore`()
SQL SECURITY DEFINER
BEGIN
  DELETE FROM Credentials;
END
-- $$


DROP PROCEDURE IF EXISTS`CleanFileStore`;
-- $$


CREATE PROCEDURE `CleanFileStore`()
SQL SECURITY DEFINER
BEGIN
  DELETE FROM FileStorageData;
  DELETE FROM ApplicationStorageData;
END
-- $$
 

DROP PROCEDURE IF EXISTS`CleanAccountingStore`;
-- $$


CREATE PROCEDURE `CleanAccountingStore`()
SQL SECURITY DEFINER
BEGIN
  DELETE FROM ApplicationView;
  DELETE FROM WorkUnitView;
  DELETE FROM ResourceView;
END
-- $$


DROP PROCEDURE IF EXISTS`CleanReportingStore`;
-- $$


CREATE PROCEDURE `CleanReportingStore`()
SQL SECURITY DEFINER
BEGIN
  DELETE FROM ReportData;
END
-- $$


DROP PROCEDURE IF EXISTS `CleanStore`;
-- $$


CREATE PROCEDURE `CleanStore`()
SQL SECURITY DEFINER
BEGIN
  -- DELETE FROM Files;
  -- DELETE FROM WorkUnits;
  -- DELETE FROM Applications;
  -- DELETE FROM Entities;
  -- DELETE FROM DynamicNodeInfos;
  -- DELETE FROM FileStorageData;  
  -- DELETE FROM ApplicationStorageData;
  -- DELETE FROM Credentials;

  CALL CleanReportingStore();
  CALL CleanAccountingStore();
  CALL CleanFileStore();
  CALL CleanCredentialStore();
  CALL CleanApplicationStore();
	
END
-- $$


DROP PROCEDURE IF EXISTS `CountApplications`;
-- $$


CREATE PROCEDURE `CountApplications`
(
  ApplicationId VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  -- SET NOCOUNT ON added to prevent extra result sets from
  -- interfering with SELECT statements.
  -- NOT SUPPORTED
  -- SET NOCOUNT ON;

  SELECT COUNT(Id) FROM Applications WHERE Applications.Id = CASE WHEN ApplicationId IS NULL THEN Applications.Id ELSE ApplicationId END;
END
-- $$


DROP PROCEDURE IF EXISTS `CountFiles`;
-- $$


CREATE PROCEDURE `CountFiles`
(
  OwnerId VARCHAR(36),
  FileType SMALLINT
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    COUNT(*)
  FROM
    Files
  WHERE
    Files.OwnerId = CASE WHEN OwnerId IS NULL THEN Files.OwnerId ELSE OwnerId END   
  AND
    Files.FileType = CASE WHEN FileType IS NULL THEN Files.FileType ELSE FileType END
  ;
END
-- $$


DROP PROCEDURE IF EXISTS `CountCredentials`;
-- $$


CREATE PROCEDURE `CountCredentials`
(
  UserName VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    COUNT(*)
  FROM
    Credentials
  WHERE
    Credentials.UserName = UserName;
END
-- $$


DROP PROCEDURE IF EXISTS `CountGroups`;
-- $$


CREATE PROCEDURE `CountGroups`
(
  GroupName VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    COUNT(*)
  FROM
    Groups
  WHERE
    Groups.GroupName = GroupName;
END
-- $$


DROP PROCEDURE IF EXISTS `CreateApplication`;
-- $$


CREATE PROCEDURE `CreateApplication`
(
  ApplicationID VARCHAR(36),
  DisplayName VARCHAR(50),
  UseFileTransfer BIT,
  CreatedDateTime DATETIME,
  FinishedDateTime DATETIME,
  State SMALLINT,
  UserCredential LONGBLOB,
  UserCredentialLength BIGINT,
  StorageServerUri VARCHAR(100),
  ManagerUri VARCHAR(100),
  ManagerServiceName VARCHAR(50),
  Metadata LONGBLOB
)
SQL SECURITY DEFINER
BEGIN
  START TRANSACTION;
    INSERT INTO Entities(ID) VALUES(ApplicationID);
    INSERT INTO Applications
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
        ApplicationID,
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
      );
    SELECT COUNT(Id) FROM Applications WHERE ID = ApplicationID;
  COMMIT WORK;
END
-- $$


DROP PROCEDURE IF EXISTS `GetApplication`;
-- $$


CREATE PROCEDURE `GetApplication`
(
  ApplicationID	VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    Applications.Id,
    Applications.DisplayName,
    Applications.UseFileTransfer,
    Applications.UserCredential,
    Applications.CreatedDateTime,
    Applications.FinishedDateTime,
    Applications.State,
    Applications.UserCredentialLength,
    Applications.StorageServerUri,
    Applications.ManagerUri,
    Applications.ManagerServiceName
  FROM
    Applications
  WHERE
    Applications.Id = CASE WHEN ApplicationID IS NULL THEN Applications.Id ELSE ApplicationID END
  ORDER BY
    Applications.State;
END
-- $$


DROP PROCEDURE IF EXISTS `GetApplicationNodes`;
-- $$


CREATE PROCEDURE `GetApplicationNodes`
(
  ApplicationID	VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  SELECT 
    DISTINCT NodeId 
  FROM 
    WorkUnits 
  WHERE 
    WorkUnits.ApplicationId = ApplicationId;
END
-- $$


DROP PROCEDURE IF EXISTS `GetApplicationState`;
-- $$


CREATE PROCEDURE `GetApplicationState`
(
  ApplicationID VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    Applications.State
  FROM
    Applications
  WHERE
    Applications.Id = CASE WHEN ApplicationID IS NULL THEN Applications.Id ELSE ApplicationID END;
END
-- $$


DROP PROCEDURE IF EXISTS `GetApplicationView`;
-- $$


CREATE PROCEDURE `GetApplicationView`
(
  Id VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    ApplicationView.Id,
    ApplicationView.UserId,
    ApplicationView.Description,
    ApplicationView.StartTime,
    ApplicationView.FinishTime,
    ApplicationView.AvgCompletionTime,
    ApplicationView.AvgStageOutTime,
    ApplicationView.AvgWaitingTime,
    ApplicationView.EstimatedCompletionTime,
    ApplicationView.Total,
    ApplicationView.Completed,
    ApplicationView.Failed,
    ApplicationView.Aborted,
    ApplicationView.Queued,
    ApplicationView.Running,
    ApplicationView.StagingIn,
    ApplicationView.StagingOut,
    ApplicationView.Unsubmitted,
    ApplicationView.Rejected,
    ApplicationView.Unknown,
    ApplicationView.Resources,
    ApplicationView.Cost,
    ApplicationView.MasterService
  FROM
    ApplicationView
  WHERE
    ApplicationView.Id = Id;
END
-- $$


DROP PROCEDURE IF EXISTS `GetApplicationViewByUser`;
-- $$


CREATE PROCEDURE `GetApplicationViewByUser`
(
  UserId VARCHAR(50)
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    ApplicationView.Id,
    ApplicationView.UserId,
    ApplicationView.Description,
    ApplicationView.StartTime,
    ApplicationView.FinishTime,
    ApplicationView.AvgCompletionTime,
    ApplicationView.AvgStageOutTime,
    ApplicationView.AvgWaitingTime,
    ApplicationView.EstimatedCompletionTime,
    ApplicationView.Total,
    ApplicationView.Completed,
    ApplicationView.Failed,
    ApplicationView.Aborted,
    ApplicationView.Queued,
    ApplicationView.Running,
    ApplicationView.StagingIn,
    ApplicationView.StagingOut,
    ApplicationView.Unsubmitted,
    ApplicationView.Rejected,
    ApplicationView.Unknown,
    ApplicationView.Resources,
    ApplicationView.Cost,
    ApplicationView.MasterService
  FROM
    ApplicationView
  WHERE
    ApplicationView.UserId = CASE WHEN UserId IS NULL THEN ApplicationView.UserId ELSE UserId END;
END
-- $$


DROP PROCEDURE IF EXISTS `GetApplicationViewByTime`;
-- $$


CREATE PROCEDURE `GetApplicationViewByTime`
(
  FromDate DATETIME,
  ToDate   DATETIME
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    ApplicationView.Id,
    ApplicationView.UserId,
    ApplicationView.Description,
    ApplicationView.StartTime,
    ApplicationView.FinishTime,
    ApplicationView.AvgCompletionTime,
    ApplicationView.AvgStageOutTime,
    ApplicationView.AvgWaitingTime,
    ApplicationView.EstimatedCompletionTime,
    ApplicationView.Total,
    ApplicationView.Completed,
    ApplicationView.Failed,
    ApplicationView.Aborted,
    ApplicationView.Queued,
    ApplicationView.Running,
    ApplicationView.StagingIn,
    ApplicationView.StagingOut,
    ApplicationView.Unsubmitted,
    ApplicationView.Rejected,
    ApplicationView.Unknown,
    ApplicationView.Resources,
    ApplicationView.Cost,
    ApplicationView.MasterService
  FROM
    ApplicationView
  WHERE
    ApplicationView.FinishTime >= FromDate AND ApplicationView.FinishTime <= ToDate;
END
-- $$


DROP PROCEDURE IF EXISTS `GetCredentials`;
-- $$


CREATE PROCEDURE `GetCredentials`
(
  UserName VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    Credentials.UserName,
    Credentials.Password,
    Credentials.FullName,
    Credentials.Description
  FROM
    Credentials
  WHERE
    Credentials.UserName = CASE WHEN UserName IS NULL THEN Credentials.UserName ELSE UserName END;  
END
-- $$


DROP PROCEDURE IF EXISTS `GetCredentialsWithGroups`;
-- $$


CREATE PROCEDURE `GetCredentialsWithGroups`
(
  UserName VARCHAR(36)
)
SQL SECURITY DEFINER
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
    Credentials.UserName = CASE WHEN UserName IS NULL THEN Credentials.UserName ELSE UserName END
  ORDER BY Credentials.UserName;
END
-- $$


DROP PROCEDURE IF EXISTS `GetCredentialsWithGroupsByGroupName`;
-- $$


CREATE PROCEDURE `GetCredentialsWithGroupsByGroupName`
(
  GroupName VARCHAR(36)
)
SQL SECURITY DEFINER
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
    CASE 
      WHEN GroupName IS NULL THEN 
        TRUE
      ELSE 
        GroupName IN (SELECT GroupCredentials.GroupName 
                      FROM   GroupCredentials
                      WHERE  GroupCredentials.UserName = Credentials.UserName)
      END
  ORDER BY Credentials.UserName;
END
-- $$


DROP PROCEDURE IF EXISTS `GetDynamicNodeInfo`;
-- $$


CREATE PROCEDURE `GetDynamicNodeInfo`
(
  NodeId VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    DynamicNodeInfos.Name,      
    DynamicNodeInfos.DoneWorkUnits,    
    DynamicNodeInfos.FailedWorkUnits,
    DynamicNodeInfos.ActiveWorkUnits,
    DynamicNodeInfos.QueuedWorkUnits,
    DynamicNodeInfos.Quarantine
  FROM
    DynamicNodeInfos
  WHERE
    DynamicNodeInfos.NodeId = NodeId;
END
-- $$


DROP PROCEDURE IF EXISTS `GetFileStorageData`;
-- $$


CREATE PROCEDURE `GetFileStorageData`
(
  FilePath VARCHAR(100),
  OwnerId VARCHAR(36),
  ApplicationId VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    FileStorageData.OwnerId,
    FileStorageData.FilePath,
    FileStorageData.FileDataType,
    FileStorageData.FileSize,
    FileStorageData.Status,
    FileStorageData.StartTime,
    FileStorageData.FinishTime,
    FileStorageData.RemoteEndPoint
  FROM
    FileStorageData
  WHERE
    FileStorageData.FilePath = CASE WHEN FilePath IS NULL THEN FileStorageData.FilePath ELSE FilePath END   AND
    FileStorageData.OwnerId = CASE WHEN OwnerId IS NULL THEN FileStorageData.OwnerId ELSE OwnerId END   AND
    FileStorageData.ApplicationId = CASE WHEN ApplicationId IS NULL THEN FileStorageData.ApplicationId ELSE ApplicationId END;
END
-- $$


DROP PROCEDURE IF EXISTS `GetFiles`;
-- $$


CREATE PROCEDURE `GetFiles`
(
  OwnerId VARCHAR(36),
  FileType SMALLINT,
  Ready BIT(1), 
  Attributes SMALLINT
)
SQL SECURITY DEFINER
BEGIN
  -- SET NOCOUNT ON added to prevent extra result sets from
  -- interfering with SELECT statements.
  -- NOT SUPPORTED
  -- SET NOCOUNT ON;

  SELECT
    Files.FileName,
    Files.FileType,
    Files.OwnerId,
    Files.DefaultServerUri,
    Files.Attributes,
    Files.Ready,
    Files.StorageBucketId,
    Files.VirtualPath
  FROM
    Files
  WHERE
    Files.FileType = CASE WHEN FileType IS NULL THEN Files.FileType ELSE FileType END AND
    Files.OwnerId = CASE WHEN OwnerId IS NULL THEN Files.OwnerId ELSE OwnerId END AND
    -- [DK] NOTE: Since Attributes in an integer representing a set of flags, we could
    --            alternatively use a bitwise & operation to determine if any of the 
    --            given flags (specified in the parameter) has been set
    Files.Attributes = CASE WHEN Attributes IS NULL THEN Files.Attributes ELSE Attributes END AND
    Files.Ready = CASE WHEN Ready IS NULL THEN Files.Ready ELSE Ready END
  ORDER BY
    Files.OwnerId ASC,
    Files.FileName ASC,
    Files.FileType ASC;
END
-- $$


DROP PROCEDURE IF EXISTS `GetGroupsAndPermissions`;
-- $$


CREATE PROCEDURE `GetGroupsAndPermissions`
(
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    Groups.GroupName, GroupPermissions.PermissionName
  FROM
    Groups LEFT JOIN GroupPermissions
  ON
    Groups.GroupName = GroupPermissions.GroupName;
END
-- $$


DROP PROCEDURE IF EXISTS `GetApplicationStorageData`;
-- $$


CREATE PROCEDURE `GetApplicationStorageData`
(
  ApplicationId VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    ApplicationStorageData.ApplicationId,
    ApplicationStorageData.UserId,
    ApplicationStorageData.ServiceUri,
    ApplicationStorageData.ServiceName
  FROM
    ApplicationStorageData
  WHERE
    ApplicationStorageData.ApplicationId = CASE WHEN ApplicationId IS NULL THEN ApplicationStorageData.ApplicationId ELSE ApplicationId END;
END
-- $$


DROP PROCEDURE IF EXISTS `GetPermissions`;
-- $$


CREATE PROCEDURE `GetPermissions`
(
  GroupName VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    GroupPermissions.PermissionName
  FROM
    GroupPermissions
  WHERE
    GroupPermissions.GroupName = GroupName;
END
-- $$


DROP PROCEDURE IF EXISTS `GetResourceViewByApplication`;
-- $$


CREATE PROCEDURE `GetResourceViewByApplication`
(
  Application VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    ResourceView.Resource,
    ResourceView.Application,
    ResourceView.ResourceCost,
    ResourceView.Consumption,
    ResourceView.CompletedTasks,
    ResourceView.FailedTasks,
    ResourceView.AbortedTasks,
    ResourceView.RejectedTasks
  FROM
    ResourceView
  WHERE
    ResourceView.Application = Application;
END
-- $$


DROP PROCEDURE IF EXISTS `GetWorkUnits`;
-- $$


CREATE PROCEDURE `GetWorkUnits`
(
  ApplicationId	VARCHAR(36),
  Id VARCHAR(36), 
  WorkUnitState SMALLINT,
  NodeId VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  IF NodeId IS NULL THEN
    SELECT
      WorkUnits.Id,
      WorkUnits.ApplicationId,
      WorkUnits.State,
      WorkUnits.ReservationId,
      WorkUnits.NodeId,
      WorkUnits.ResubmitMode,
      WorkUnits.SubmissionTime,
      WorkUnits.QueuedTime,
      WorkUnits.ScheduleTime,
      WorkUnits.CompletionTime,
      WorkUnits.Name,
      WorkUnits.Preemptable,
      WorkUnits.MaximumExecutionTime,
      WorkUnits.Priority,
      WorkUnits.Instance,
      WorkUnits.InstanceSize
    FROM
      WorkUnits
    WHERE
      WorkUnits.ApplicationId  = CASE WHEN ApplicationId IS NULL THEN WorkUnits.ApplicationId ELSE ApplicationId END     AND
      WorkUnits.State = CASE WHEN WorkUnitState IS NULL THEN WorkUnits.State ELSE WorkUnitState END     AND
      WorkUnits.Id  = CASE WHEN Id IS NULL THEN  WorkUnits.Id ELSE Id END
    ORDER BY
      WorkUnits.Name;
  ELSE
    SELECT
      WorkUnits.Id,
      WorkUnits.ApplicationId,
      WorkUnits.State,
      WorkUnits.ReservationId,
      WorkUnits.NodeId,
      WorkUnits.ResubmitMode,
      WorkUnits.SubmissionTime,
      WorkUnits.QueuedTime,
      WorkUnits.ScheduleTime,
      WorkUnits.CompletionTime,
      WorkUnits.Name,
      WorkUnits.Preemptable,
      WorkUnits.MaximumExecutionTime,
      WorkUnits.Priority,
      WorkUnits.Instance,
      WorkUnits.InstanceSize
    FROM
      WorkUnits
    WHERE
      WorkUnits.ApplicationId = CASE WHEN ApplicationId IS NULL THEN WorkUnits.ApplicationId ELSE ApplicationId END  AND
      WorkUnits.State = CASE WHEN WorkUnitState IS NULL THEN WorkUnits.State ELSE WorkUnitState END  AND
      WorkUnits.Id  = CASE WHEN Id IS NULL THEN  WorkUnits.Id ELSE Id END  AND
      WorkUnits.NodeId  = CASE WHEN NodeId IS NULL THEN  WorkUnits.NodeId ELSE NodeId END
    ORDER BY
      WorkUnits.Name;
  END IF;
END
-- $$


DROP PROCEDURE IF EXISTS `GetQueuedWorkUnits`;
-- $$


CREATE PROCEDURE `GetQueuedWorkUnits`
(
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    WorkUnits.Id,
    WorkUnits.ApplicationId,
    WorkUnits.State,
    WorkUnits.ReservationId,
    WorkUnits.NodeId,
    WorkUnits.ResubmitMode,
    WorkUnits.SubmissionTime,
    WorkUnits.QueuedTime,
    WorkUnits.ScheduleTime,
    WorkUnits.CompletionTime,
    WorkUnits.Name,
    WorkUnits.Preemptable,
    WorkUnits.MaximumExecutionTime,
    WorkUnits.Priority,
    WorkUnits.Instance,
    WorkUnits.InstanceSize
  FROM
    WorkUnits
  WHERE
    WorkUnits.State = 5
  ORDER BY
      WorkUnits.SubmissionTime;
END
-- $$


DROP PROCEDURE IF EXISTS `GetWorkUnitState`;
-- $$


CREATE PROCEDURE `GetWorkUnitState`
(
  Id VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  SELECT WorkUnits.State FROM WorkUnits WHERE WorkUnits.Id = Id;
END
-- $$


DROP PROCEDURE IF EXISTS `GetWorkUnitStates`;
 -- $$


CREATE PROCEDURE `GetWorkUnitStates`
(
  ApplicationId VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    WorkUnits.Id,
    WorkUnits.State
  FROM
    WorkUnits
  WHERE
    WorkUnits.ApplicationId = ApplicationId;
END
-- $$


DROP PROCEDURE IF EXISTS `GetWorkUnitViewByApplication`;
-- $$


CREATE PROCEDURE `GetWorkUnitViewByApplication`
(
  Application VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    WorkUnitView.Id,
    WorkUnitView.Application,
    WorkUnitView.Description,
    WorkUnitView.Name,
    WorkUnitView.SubmittedNode,
    WorkUnitView.Status,
    WorkUnitView.SubmitTime,
    WorkUnitView.ScheduleTime,
    WorkUnitView.CompleteTime
  FROM
    WorkUnitView
  WHERE
    WorkUnitView.Application = Application;
END
-- $$



DROP PROCEDURE IF EXISTS `RemoveApplication`;
-- $$


CREATE PROCEDURE `RemoveApplication`
(
  ApplicationID	VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  START TRANSACTION;
    DELETE FROM Entities
      WHERE Entities.Id IN ( SELECT WorkUnits.Id FROM WorkUnits WHERE WorkUnits.ApplicationId = ApplicationId )
    ;
    DELETE FROM Entities WHERE Entities.Id IN (SELECT Applications.Id FROM Applications WHERE Id = ApplicationID);
    SELECT ROW_COUNT();
  COMMIT WORK;
END
-- $$


DROP PROCEDURE IF EXISTS `RemoveApplicationView`;
-- $$


CREATE PROCEDURE `RemoveApplicationView`
(
  Id VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  DELETE FROM ApplicationView WHERE ApplicationView.Id = Id;
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `RemoveCredential`;
-- $$


CREATE PROCEDURE `RemoveCredential`
(
  UserName VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  DELETE FROM Credentials WHERE Credentials.UserName = UserName;
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `RemoveGroup`;
-- $$


CREATE PROCEDURE `RemoveGroup`
(
  GroupName VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  DELETE FROM Groups WHERE Groups.GroupName = GroupName;
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `RemoveGroupCredential`;
-- $$

--
-- Removes the given group-user entry, or all 
-- entries related to a user, if GroupName is
-- NULL
--
CREATE PROCEDURE `RemoveGroupCredential`
(
  GroupName VARCHAR(36),
  UserName VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  IF GroupName IS NOT NULL THEN
    DELETE FROM 
      GroupCredentials
    WHERE 
      GroupCredentials.GroupName = GroupName AND 
      GroupCredentials.UserName = UserName;  
  ELSE
    DELETE FROM 
      GroupCredentials
    WHERE 
      GroupCredentials.UserName = UserName;      
  END IF;
     SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `RemoveGroupPermission`;
-- $$


CREATE PROCEDURE `RemoveGroupPermission`
(
  GroupName VARCHAR(36),
  PermissionName VARCHAR(36)
)
SQL SECURITY DEFINER
BEGIN
  DELETE FROM 
    GroupPermissions 
  WHERE 
    GroupPermissions.GroupName = GroupName AND 
    GroupPermissions.PermissionName = PermissionName;
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `RemoveFileStorageData`;
-- $$


CREATE PROCEDURE `RemoveFileStorageData`
(
  FilePath VARCHAR(100),
  OwnerId VARCHAR(36),
  ApplicationId varchar(36)
)
SQL SECURITY DEFINER
BEGIN
  DELETE FROM
    FileStorageData
  WHERE
    FileStorageData.FilePath = CASE WHEN FilePath IS NULL THEN FileStorageData.FilePath else FilePath END   AND
    FileStorageData.OwnerId = CASE WHEN OwnerId IS NULL THEN FileStorageData.OwnerId else OwnerId END   AND
    FileStorageData.ApplicationId = CASE WHEN ApplicationId IS NULL THEN FileStorageData.ApplicationId else ApplicationId END;
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `RemoveApplicationStorageData`;
-- $$


CREATE PROCEDURE `RemoveApplicationStorageData`
(
  ApplicationId VARCHAR(36),
  ServiceUri VARCHAR(100),
  ServiceName VARCHAR(50)
)
SQL SECURITY DEFINER
BEGIN
  DELETE FROM
    ApplicationStorageData
  WHERE
    ApplicationStorageData.ApplicationId = ApplicationId AND
    ApplicationStorageData.ServiceUri = CASE WHEN ServiceUri IS NULL THEN ApplicationStorageData.ServiceUri ELSE ServiceUri END AND
    ApplicationStorageData.ServiceName = CASE WHEN ServiceName IS NULL THEN ApplicationStorageData.ServiceName ELSE ServiceName END;
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `UpdateApplication`;
-- $$


CREATE PROCEDURE `UpdateApplication`
(
  ApplicationID VARCHAR(36),
  FinishedDateTime DATETIME,
  State SMALLINT
)
SQL SECURITY DEFINER
BEGIN
  START TRANSACTION;
    UPDATE
      Applications
    SET
      Applications.FinishedDateTime = FinishedDateTime,
      Applications.State = State
    WHERE
      Applications.Id = ApplicationID;
    SELECT ROW_COUNT();
  COMMIT WORK;
END
-- $$


DROP PROCEDURE IF EXISTS `UpdateCredential`;
-- $$


CREATE PROCEDURE `UpdateCredential`
(
  UserName VARCHAR(36),
  Password VARCHAR(36),
  FullName VARCHAR(100),
  Description VARCHAR(200)
)
SQL SECURITY DEFINER
BEGIN
  UPDATE Credentials 
  SET
    Credentials.Password = Password,
    Credentials.FullName = FullName,
    Credentials.Description = Description
  WHERE
    Credentials.UserName = UserName;
   SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `UpdateDynamicNodeInfo`;
-- $$


CREATE PROCEDURE `UpdateDynamicNodeInfo`
(
  NodeId VARCHAR(36),
  Name VARCHAR(200),
  DoneWorkUnits INT,
  FailedWorkUnits INT,
  QueuedWorkUnits INT,
  ActiveWorkUnits INT,
  Quarantine BIT(1)
)
SQL SECURITY DEFINER
BEGIN
  UPDATE
    DynamicNodeInfos
  SET
    DynamicNodeInfos.Name = Name,
    DynamicNodeInfos.DoneWorkUnits = DoneWorkUnits,
    DynamicNodeInfos.FailedWorkUnits = FailedWorkUnits,
    DynamicNodeInfos.QueuedWorkUnits = QueuedWorkUnits,
    DynamicNodeInfos.ActiveWorkUnits = ActiveWorkUnits,
    DynamicNodeInfos.Quarantine = CASE WHEN Quarantine IS NULL THEN DynamicNodeInfos.Quarantine ELSE Quarantine END
  WHERE
    DynamicNodeInfos.NodeId = NodeId;
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `UpdateFile`;
-- $$


CREATE PROCEDURE `UpdateFile`
(
  OwnerId VARCHAR(36),
  FileName VARCHAR(1024),
  FileType SMALLINT,
  ServerUri VARCHAR(50),
  Ready BIT(1),
  StorageBucketId VARCHAR(50),
  VirtualPath VARCHAR(1024)
)
SQL SECURITY DEFINER
BEGIN
  -- SET NOCOUNT ON added to prevent extra result sets from
  -- interfering with SELECT statements.
  -- NOT SUPPORTED!
  -- SET NOCOUNT ON;

  UPDATE
    Files
  SET
    Files.DefaultServerUri = ServerUri,
    Files.Ready = Ready,
    Files.StorageBucketId = StorageBucketId,
    Files.VirtualPath = VirtualPath
  WHERE
    (Files.OwnerId = OwnerId) AND
    (Files.FileName = FileName) AND
    (Files.FileType = FileType);
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `UpdateFileStorageData`;
-- $$


CREATE PROCEDURE `UpdateFileStorageData`
(
  OwnerId VARCHAR(36),
  FilePath VARCHAR(100),
  FileDataType SMALLINT,
  FileSize INT,
  Status SMALLINT, 
  StartTime datetime,
  FinishTime datetime,
  RemoteEndPoint VARCHAR(100)
)
SQL SECURITY DEFINER
BEGIN
  UPDATE
    FileStorageData
  SET
    FileStorageData.FileDataType = FileDataType,
    FileStorageData.FileSize = CASE WHEN FileSize IS NULL THEN FileStorageData.FileSize ELSE FileSize END,
    FileStorageData.Status = Status, 
    FileStorageData.StartTime = CASE WHEN StartTime IS NULL THEN FileStorageData.StartTime ELSE StartTime END,
    FileStorageData.FinishTime = CASE WHEN FinishTime IS NULL THEN FileStorageData.FinishTime ELSE FinishTime END,
    FileStorageData.RemoteEndPoint = CASE WHEN RemoteEndPoint IS NULL THEN FileStorageData.RemoteEndPoint ELSE RemoteEndPoint END
  WHERE
    (FileStorageData.FilePath = FilePath) AND
    (FileStorageData.OwnerId = OwnerId);
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `UpdateWorkUnit`;
-- $$


CREATE PROCEDURE `UpdateWorkUnit`
(
  WorkUnitId VARCHAR (36),
  ReservationId VARCHAR(36),
  NodeId VARCHAR(36),
  State SMALLINT,
  ResubmitMode SMALLINT,
  SubmissionTime DATETIME,
  QueuedTime DATETIME, 
  ScheduleTime DATETIME,
  CompletionTime DATETIME,
  Name VARCHAR(50),
  Instance LONGBLOB,
  InstanceSize BIGINT
)
SQL SECURITY DEFINER
BEGIN
  UPDATE
    WorkUnits
  SET
    WorkUnits.State = State,
    WorkUnits.ReservationId = ReservationId,
    WorkUnits.NodeId = CASE WHEN NodeId IS NULL THEN WorkUnits.NodeId ELSE NodeId END,
    WorkUnits.ResubmitMode = CASE WHEN ResubmitMode IS NULL THEN WorkUnits.ResubmitMode ELSE ResubmitMode END,
    WorkUnits.SubmissionTime = CASE WHEN SubmissionTime IS NULL THEN WorkUnits.SubmissionTime ELSE SubmissionTime END,
    WorkUnits.QueuedTime = CASE WHEN QueuedTime IS NULL THEN WorkUnits.QueuedTime ELSE QueuedTime END,
    WorkUnits.ScheduleTime = CASE WHEN ScheduleTime IS NULL THEN WorkUnits.ScheduleTime ELSE ScheduleTime END,
    WorkUnits.CompletionTime = CASE WHEN CompletionTime IS NULL THEN WorkUnits.CompletionTime ELSE CompletionTime END,
    WorkUnits.Name = CASE WHEN Name IS NULL THEN WorkUnits.Name ELSE Name END,
    WorkUnits.Instance = CASE WHEN Instance IS NULL THEN WorkUnits.Instance ELSE Instance END,
    WorkUnits.InstanceSize = CASE WHEN InstanceSize IS NULL THEN WorkUnits.InstanceSize ELSE InstanceSize END
  WHERE
    WorkUnits.Id = WorkUnitId;
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `WorkUnitHasFiles`;
-- $$


CREATE PROCEDURE `WorkUnitHasFiles`
(
  WorkUnitId VARCHAR(36),
  FileType SMALLINT
)
SQL SECURITY DEFINER
BEGIN
  -- SET NOCOUNT ON added to prevent extra result sets from
  -- interfering with SELECT statements.
  -- NOT SUPPORTED
  -- SET NOCOUNT ON;

  SELECT
    COUNT(*)
  FROM
    Files
  WHERE
    Files.OwnerId = WorkUnitId AND
    Files.FileType = CASE WHEN FileType IS NULL THEN Files.FileType ELSE FileType END;
END
-- $$


DROP PROCEDURE IF EXISTS `GetReportData`;
-- $$


CREATE PROCEDURE `GetReportData`
(
  Type VARCHAR(200),
  FromDate bigint,
  ToDate bigint
)
SQL SECURITY DEFINER
BEGIN
  SELECT
    ReportData.Node,
    ReportData.ServiceName,
    ReportData.Date,
    ReportData.Format,
    ReportData.BinaryData,
    ReportData.TextData
  FROM
    ReportData
  WHERE
    ReportData.Date >= FromDate AND
    ReportData.Date <= ToDate AND
    ReportData.Type = Type;
END
-- $$


DROP PROCEDURE IF EXISTS `SaveReportData`;
-- $$


CREATE PROCEDURE `SaveReportData`
(
  Node VARCHAR(200),
  ServiceName VARCHAR(200),
  Date bigint,
  Type VARCHAR(200),
  Format SMALLINT(1), 
  BinaryData LONGBLOB,
  TextData VARCHAR(64000)
)
SQL SECURITY DEFINER
BEGIN
  INSERT INTO ReportData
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
	Node,
	ServiceName,
	Date,
	Type,
        Format,
	BinaryData,
        TextData
    );
  SELECT ROW_COUNT();
END
-- $$


DROP PROCEDURE IF EXISTS `ClearReportData`;
-- $$


CREATE PROCEDURE `ClearReportData`
(
  Type varchar(200),   
  FromDate bigint,
  ToDate bigint
)
SQL SECURITY DEFINER
BEGIN
  DELETE FROM ReportData
  WHERE 
     ReportData.Type = CASE WHEN Type IS NULL THEN ReportData.Type ELSE Type END AND
     ReportData.Date > CASE WHEN FromDate IS NULL THEN ReportData.Date ELSE Type END AND
     ReportData.Date < CASE WHEN ToDate IS NULL THEN ReportData.Date ELSE Type END;
  SELECT ROW_COUNT();
END
-- $$
