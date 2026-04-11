DROP TABLE IF EXISTS `GroupPermissions`;
-- $$

DROP TABLE IF EXISTS `GroupCredentials`;
-- $$

DROP TABLE IF EXISTS `Groups`;
-- $$

DROP TABLE IF EXISTS `Credentials`;
-- $$

DROP TABLE IF EXISTS `DynamicNodeInfos`;
-- $$

DROP TABLE IF EXISTS `Files`;
-- $$

DROP TABLE IF EXISTS `WorkUnits`;
-- $$

DROP TABLE IF EXISTS `WorkUnitStates`;
-- $$

DROP TABLE IF EXISTS `Applications`;
-- $$

DROP TABLE IF EXISTS `ResourceView`;
-- $$

DROP TABLE IF EXISTS `WorkUnitView`;
-- $$

DROP TABLE IF EXISTS `ApplicationView`;
-- $$

DROP TABLE IF EXISTS `Entities`;
-- $$

DROP TABLE IF EXISTS `FileStorageData`;
-- $$

DROP TABLE IF EXISTS `ApplicationStorageData`;
-- $$

DROP TABLE IF EXISTS `ReportData`;
-- $$

DROP PROCEDURE IF EXISTS `AddApplicationView`;
-- $$

DROP PROCEDURE IF EXISTS `AddCredential`;
-- $$

DROP PROCEDURE IF EXISTS `AddDynamicNodeInfo`;
-- $$

DROP PROCEDURE IF EXISTS `AddFile`;
-- $$

DROP PROCEDURE IF EXISTS `AddFileStorageData`;
-- $$

DROP PROCEDURE IF EXISTS `AddGroup`;
-- $$

DROP PROCEDURE IF EXISTS `AddGroupCredential`;
-- $$

DROP PROCEDURE IF EXISTS `AddGroupPermission`;
-- $$

DROP PROCEDURE IF EXISTS `AddFileStorageData`;
-- $$

DROP PROCEDURE IF EXISTS `AddResourceView`;
-- $$ 

DROP PROCEDURE IF EXISTS `AddWorkUnit`;
-- $$

DROP PROCEDURE IF EXISTS `AddWorkUnitView`;
-- $$

DROP PROCEDURE IF EXISTS `CleanStore`;
-- $$

DROP PROCEDURE IF EXISTS `CleanApplicationStore`;
-- $$

DROP PROCEDURE IF EXISTS `CleanAccountingStore`;
-- $$

DROP PROCEDURE IF EXISTS `CleanFileStore`;
-- $$

DROP PROCEDURE IF EXISTS `CleanCredentialStore`;
-- $$

DROP PROCEDURE IF EXISTS `CleanReportingStore`;
-- $$

DROP PROCEDURE IF EXISTS `ClearReportData`;
-- $$

DROP PROCEDURE IF EXISTS `CountApplications`;
-- $$

DROP PROCEDURE IF EXISTS `CountCredentials`;
-- $$

DROP PROCEDURE IF EXISTS `CountGroups`;
-- $$

DROP PROCEDURE IF EXISTS `CountFiles`;
-- $$

DROP PROCEDURE IF EXISTS `CreateApplication`;
-- $$

DROP PROCEDURE IF EXISTS `GetApplication`;
-- $$

DROP PROCEDURE IF EXISTS `GetApplicationNodes`;
-- $$

DROP PROCEDURE IF EXISTS `GetApplicationState`;
-- $$

DROP PROCEDURE IF EXISTS `GetApplicationView`;
-- $$

DROP PROCEDURE IF EXISTS `GetApplicationViewByUser`;
-- $$

DROP PROCEDURE IF EXISTS `GetApplicationViewByTime`;
-- $$

DROP PROCEDURE IF EXISTS `GetCredentials`;
-- $$

DROP PROCEDURE IF EXISTS `GetCredentialsWithGroups`;
-- $$

DROP PROCEDURE IF EXISTS `GetCredentialsWithGroupsByGroupName`;
-- $$

DROP PROCEDURE IF EXISTS `GetDynamicNodeInfo`;
-- $$

DROP PROCEDURE IF EXISTS `GetFileStorageData`;
-- $$

DROP PROCEDURE IF EXISTS `GetFiles`;
-- $$

DROP PROCEDURE IF EXISTS `GetGroupsAndPermissions`;
-- $$

DROP PROCEDURE IF EXISTS `GetApplicationStorageData`;
-- $$

DROP PROCEDURE IF EXISTS `AddApplicationStorageData`;
-- $$

DROP PROCEDURE IF EXISTS `GetPermissions`;
-- $$

DROP PROCEDURE IF EXISTS `GetResourceViewByApplication`;
-- $$

DROP PROCEDURE IF EXISTS `GetWorkUnits`;
-- $$

DROP PROCEDURE IF EXISTS `GetQueuedWorkUnits`;
-- $$

DROP PROCEDURE IF EXISTS `GetWorkUnitState`;
-- $$

DROP PROCEDURE IF EXISTS `GetWorkUnitStates`;
-- $$

DROP PROCEDURE IF EXISTS `GetWorkUnitViewByApplication`;
-- $$

DROP PROCEDURE IF EXISTS `RemoveApplication`;
-- $$

DROP PROCEDURE IF EXISTS `RemoveApplicationView`;
-- $$

DROP PROCEDURE IF EXISTS `RemoveCredential`;
-- $$

DROP PROCEDURE IF EXISTS `RemoveFileStorageData`;
-- $$

DROP PROCEDURE IF EXISTS `RemoveGroup`;
-- $$

DROP PROCEDURE IF EXISTS `RemoveGroupCredential`;
-- $$

DROP PROCEDURE IF EXISTS `RemoveGroupPermission`;
-- $$

DROP PROCEDURE IF EXISTS `RemoveApplicationStorageData`;
-- $$

DROP PROCEDURE IF EXISTS `UpdateApplication`;
-- $$

DROP PROCEDURE IF EXISTS `UpdateCredential`;
-- $$

DROP PROCEDURE IF EXISTS `UpdateDynamicNodeInfo`;
-- $$

DROP PROCEDURE IF EXISTS `UpdateFile`;
-- $$

DROP PROCEDURE IF EXISTS `UpdateFileStorageData`;
-- $$

DROP PROCEDURE IF EXISTS `UpdateWorkUnit`;
-- $$

DROP PROCEDURE IF EXISTS `WorkUnitHasFiles`;
-- $$

DROP PROCEDURE IF EXISTS `GetReportData`;
-- $$

DROP PROCEDURE IF EXISTS `SaveReportData`;
-- $$
