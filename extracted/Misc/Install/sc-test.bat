@echo off

::argument %1 -- Name of the host to connect to or its IP address
::argument %2 -- Username of the administrative credentials to connect with

if '%1' == '' echo "Usage - sc-test.bat host username" && goto :exit
if '%2' == '' echo "Usage - sc-test.bat host username" && goto :exit

@echo [1] sc-test: connecting to (%1,user:%2)
NET USE \\%1\IPC$ /USER:%2
@echo [2] sc-test: accessing service controller.
SC \\%1 query
@echo [3] removing connection.
NET USE \\%1\IPC$ /D

:exit
