@echo off

SET INSTALL_DIR=%~dp0

SET RUNTIME_DIR=..\..\Runtime

cd %INSTALL_DIR%

cd %RUNTIME_DIR%

if   not   exist  Daemon  (
 md   Daemon 
 copy Repository\Daemon Daemon
)

copy "%INSTALL_DIR%daemon.xml" Daemon\daemon.xml

if  not exist Daemon\LocalRepository (
md Daemon\LocalRepository
md Daemon\LocalRepository\Container
copy Repository\Container Daemon\LocalRepository\Container
md Daemon\LocalRepository\Loader
copy Repository\Loader Daemon\LocalRepository\Loader
)



