@echo off
setlocal
cd /d "%~dp0"
if not exist target\classes\in\coaltracker\Main.class call build.bat
if errorlevel 1 exit /b 1
java -cp "target\classes;target\lib\mysql-connector-j-9.5.0.jar" in.coaltracker.Main
