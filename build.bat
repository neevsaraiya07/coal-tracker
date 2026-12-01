@echo off
setlocal
cd /d "%~dp0"
if not exist "lib\mysql-connector-j-9.5.0.jar" (
  echo Missing MySQL Connector/J. Restore it to lib\mysql-connector-j-9.5.0.jar.
  exit /b 1
)
if not exist target\classes mkdir target\classes
javac -encoding UTF-8 --release 21 -d target\classes src\main\java\in\coaltracker\Main.java
if errorlevel 1 exit /b 1
echo Build complete. Run run.bat to start Coal Tracker.
