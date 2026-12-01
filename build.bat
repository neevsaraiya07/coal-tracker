@echo off
setlocal
cd /d "%~dp0"
set "DRIVER=target\lib\mysql-connector-j-9.5.0.jar"
if not exist "%DRIVER%" (
  if not exist "target\lib" mkdir "target\lib"
  echo Downloading MySQL Connector/J 9.5.0...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference='SilentlyContinue'; Invoke-WebRequest -Uri 'https://repo.maven.apache.org/maven2/com/mysql/mysql-connector-j/9.5.0/mysql-connector-j-9.5.0.jar' -OutFile '%DRIVER%'"
  if errorlevel 1 (
    echo Could not download MySQL Connector/J. Check your internet connection and retry.
    exit /b 1
  )
)
if not exist target\classes mkdir target\classes
javac -encoding UTF-8 --release 21 -d target\classes src\main\java\in\coaltracker\Main.java
if errorlevel 1 exit /b 1
echo Build complete. Run run.bat to start Coal Tracker.
