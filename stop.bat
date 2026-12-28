@echo off
setlocal
chcp 65001 >nul 2>nul
set "JAVA_HOME=C:\Program Files\Java\jdk-21.0.12.1"
set "CATALINA_HOME=%~dp0..\apache-tomcat-9\apache-tomcat-9.0.121"
set "PATH=%JAVA_HOME%\bin;%PATH%"

if not exist "%CATALINA_HOME%\bin\shutdown.bat" (
    echo [ERROR] Tomcat not found: %CATALINA_HOME%
    pause
    exit /b 1
)

call "%CATALINA_HOME%\bin\shutdown.bat"
echo Tomcat shutdown command sent.
timeout /t 3 >nul
