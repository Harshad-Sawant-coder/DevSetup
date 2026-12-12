
@echo off
setlocal EnableExtensions

title DevSetup - MySQL Detection

echo ==========================================
echo       MYSQL ENVIRONMENT CHECK
echo ==========================================

set "MYSQLD="
set "MYSQL_SERVICE=wampmysqld64"

echo.
echo [1/3] Searching for MySQL Server...

where mysqld.exe >nul 2>&1

if not errorlevel 1 (
    for /f "delims=" %%A in ('where mysqld.exe') do (
        if not defined MYSQLD set "MYSQLD=%%A"
    )
)

if not defined MYSQLD (
    for /d %%D in ("C:\wamp64\bin\mysql\mysql*") do (
        if exist "%%D\bin\mysqld.exe" (
            set "MYSQLD=%%D\bin\mysqld.exe"
        )
    )
)

if defined MYSQLD (
    echo [FOUND] MySQL Server detected.
    echo Location: %MYSQLD%
    "%MYSQLD%" --version
) else (
    echo [MISSING] MySQL Server not detected.
)

echo.
echo [2/3] Checking MySQL Service...

sc query "%MYSQL_SERVICE%" >nul 2>&1

if not errorlevel 1 (
    sc query "%MYSQL_SERVICE%" | findstr /I "RUNNING" >nul

    if not errorlevel 1 (
        echo [RUNNING] MySQL service is active.
    ) else (
        echo [STOPPED] MySQL service is installed but stopped.
    )
) else (
    echo [INFO] WAMP MySQL service not found.
)

echo.
echo [3/3] Checking MySQL Workbench...

winget list --id Oracle.MySQLWorkbench --exact

if errorlevel 1 (
    echo [INFO] Workbench package not detected by Winget.
) else (
    echo [FOUND] Workbench package detected.
)

echo.
echo ==========================================
echo       MYSQL CHECK COMPLETED
echo ==========================================

pause
exit /b 0
