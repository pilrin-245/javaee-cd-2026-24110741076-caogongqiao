@echo off
setlocal
chcp 65001 >nul 2>nul

rem ===== 可修改的环境变量 =====
set "JAVA_HOME=C:\Program Files\Java\jdk-21.0.12.1"
set "MAVEN_HOME=C:\Program Files\JetBrains\IntelliJ IDEA 2026.1.3\plugins\maven\lib\maven3"
set "CATALINA_HOME=%~dp0..\apache-tomcat-9\apache-tomcat-9.0.121"
set "APP_NAME=StoreAccountSystem"
set "HTTP_PORT=8080"
rem ============================

set "PATH=%JAVA_HOME%\bin;%PATH%"
cd /d "%~dp0"

if not exist "%CATALINA_HOME%\bin\catalina.bat" (
    echo [ERROR] Tomcat not found: %CATALINA_HOME%
    echo Please edit run.bat and set CATALINA_HOME correctly.
    pause
    exit /b 1
)

echo [1/3] Building WAR package...
call "%MAVEN_HOME%\bin\mvn.cmd" -B clean package -DskipTests
if errorlevel 1 (
    echo [ERROR] Maven build failed.
    pause
    exit /b 1
)

echo [2/3] Deploying to Tomcat...
if exist "%CATALINA_HOME%\webapps\%APP_NAME%" rd /s /q "%CATALINA_HOME%\webapps\%APP_NAME%"
copy /Y "%~dp0target\%APP_NAME%.war" "%CATALINA_HOME%\webapps\" >nul
if errorlevel 1 (
    echo [ERROR] Copy WAR failed.
    pause
    exit /b 1
)

echo [3/3] Starting Tomcat...
call "%CATALINA_HOME%\bin\startup.bat"

echo.
echo ============================================================
echo  URL      : http://localhost:%HTTP_PORT%/%APP_NAME%/
echo  Accounts : admin / manager / cashier   (password 123456)
echo  Shutdown : stop.bat
echo ============================================================
pause
