@echo off
setlocal
chcp 65001 >nul 2>nul

rem ===== 可按本机环境修改（也支持通过环境变量覆盖）=====
if not defined MYSQL_BIN set "MYSQL_BIN=C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
if not defined DB_USER set "DB_USER=root"
if not defined DB_HOST set "DB_HOST=127.0.0.1"
if not defined DB_PORT set "DB_PORT=3306"
rem ====================================================

rem 口令不写入脚本：优先取第一个命令行参数，其次取环境变量 DB_PASSWORD，否则交互输入
if not "%~1"=="" (
    set "DB_PASS=%~1"
) else if defined DB_PASSWORD (
    set "DB_PASS=%DB_PASSWORD%"
) else (
    set /p "DB_PASS=请输入 MySQL %DB_USER%@%DB_HOST%:%DB_PORT% 的密码: "
)

if not exist "%MYSQL_BIN%" (
    echo [ERROR] mysql.exe not found: %MYSQL_BIN%
    echo Please set MYSQL_BIN or edit db-init.bat.
    pause
    exit /b 1
)

echo Rebuilding database store_db (demo data will be restored)...
"%MYSQL_BIN%" -h %DB_HOST% -P %DB_PORT% -u %DB_USER% -p"%DB_PASS%" --default-character-set=utf8mb4 < "%~dp0sql\store.sql"
if errorlevel 1 (
    echo [ERROR] Import failed. Check MySQL service and credentials.
    pause
    exit /b 1
)
echo Database store_db initialized successfully.
pause
