@echo off
setlocal
chcp 65001 >nul 2>nul
set "MYSQL_BIN=C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
set "DB_USER=root"
set "DB_PASSWORD=245478"
set "DB_HOST=127.0.0.1"
set "DB_PORT=3306"

if not exist "%MYSQL_BIN%" (
    echo [ERROR] mysql.exe not found: %MYSQL_BIN%
    echo Please edit db-init.bat and set MYSQL_BIN correctly.
    pause
    exit /b 1
)

echo Rebuilding database store_db (demo data will be restored)...
"%MYSQL_BIN%" -h %DB_HOST% -P %DB_PORT% -u %DB_USER% -p%DB_PASSWORD% --default-character-set=utf8mb4 < "%~dp0sql\store.sql"
if errorlevel 1 (
    echo [ERROR] Import failed. Check MySQL service and credentials.
    pause
    exit /b 1
)
echo Database store_db initialized successfully.
pause
