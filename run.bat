@echo off
setlocal
cd /d "%~dp0"
set "DRIVER=target\lib\mysql-connector-j-9.5.0.jar"
if not exist target\classes\in\coaltracker\Main.class call build.bat
if errorlevel 1 exit /b 1
if not exist "%DRIVER%" call build.bat
if errorlevel 1 exit /b 1
java -cp "target\classes;%DRIVER%" in.coaltracker.Main
