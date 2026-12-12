
@echo off
setlocal EnableDelayedExpansion

cd /d "%~dp0"

title DevSetup - Smart Installation Engine
color 0A

set "LOG=logs\installation.log"

set /a INSTALLED=0
set /a SKIPPED=0
set /a FAILED=0

if not exist logs mkdir logs
if not exist scripts mkdir scripts
if not exist config mkdir config

:MENU
cls
echo ==========================================
echo          DEVSETUP INSTALLER
echo       One Click, Ready to Code
echo ==========================================
echo.
echo [1] Install Everything
echo [2] Custom Installation
echo [3] Check System
echo [4] Install Academic Packages
echo [5] Install C/C++ Compiler
echo [6] Check MySQL Environment
echo [7] Exit
echo.

set /p choice=Enter your choice:

if "%choice%"=="1" goto ALL
if "%choice%"=="2" goto CUSTOM
if "%choice%"=="3" goto CHECK
if "%choice%"=="4" goto ACADEMIC
if "%choice%"=="5" goto CPP
if "%choice%"=="6" goto MYSQL
if "%choice%"=="7" exit /b

echo Invalid choice!
pause
goto MENU


:ALL
cls
echo ==========================================
echo       INSTALLING DEVELOPMENT TOOLS
echo ==========================================

set /a INSTALLED=0
set /a SKIPPED=0
set /a FAILED=0

echo Installation started: %date% %time% >> "%LOG%"

:: Programming Languages and Tools
call :INSTALL_TOOL "Python" "python --version" "Python.Python.3.13"
call :INSTALL_TOOL "Java JDK" "java -version" "EclipseAdoptium.Temurin.21.JDK"
call :INSTALL_TOOL "Git" "git --version" "Git.Git"
call :INSTALL_TOOL "Node.js" "node --version" "OpenJS.NodeJS.LTS"
call :INSTALL_TOOL "PHP" "php --version" "PHP.PHP"
call :INSTALL_TOOL "VS Code" "code --version" "Microsoft.VisualStudioCode"

:: C and C++ Compiler
echo.
echo Installing C/C++ Compiler...
call scripts\install_cpp.bat

:: Python Academic Packages
echo.
echo Installing Academic Packages...
call scripts\install_academic.bat

:: MySQL Environment Detection
echo.
echo Checking MySQL Environment...
call scripts\check_mysql.bat

goto REPORT


:CUSTOM
cls
echo ==========================================
echo          CUSTOM INSTALLATION
echo ==========================================
echo.
echo [1] Python
echo [2] Java JDK
echo [3] Git
echo [4] Node.js
echo [5] PHP
echo [6] VS Code
echo [7] Academic Packages
echo [8] MySQL Environment Check
echo [9] Return
echo.

set /p tool=Select a tool:

if "%tool%"=="1" call :INSTALL_TOOL "Python" "python --version" "Python.Python.3.13"
if "%tool%"=="2" call :INSTALL_TOOL "Java JDK" "java -version" "EclipseAdoptium.Temurin.21.JDK"
if "%tool%"=="3" call :INSTALL_TOOL "Git" "git --version" "Git.Git"
if "%tool%"=="4" call :INSTALL_TOOL "Node.js" "node --version" "OpenJS.NodeJS.LTS"
if "%tool%"=="5" call :INSTALL_TOOL "PHP" "php --version" "PHP.PHP"
if "%tool%"=="6" call :INSTALL_TOOL "VS Code" "code --version" "Microsoft.VisualStudioCode"
if "%tool%"=="7" goto ACADEMIC
if "%tool%"=="8" goto MYSQL_CUSTOM
if "%tool%"=="9" goto MENU

if not "%tool%"=="1" if not "%tool%"=="2" if not "%tool%"=="3" if not "%tool%"=="4" if not "%tool%"=="5" if not "%tool%"=="6" (
    echo Invalid selection!
)

pause
goto CUSTOM


:CHECK
call scripts\system_check.bat
pause
goto MENU


:ACADEMIC
cls
echo ==========================================
echo       ACADEMIC PACKAGE INSTALLER
echo ==========================================

if not exist scripts\install_academic.bat (
    echo [ERROR] Academic installer not found!
    pause
    goto MENU
)

call scripts\install_academic.bat

pause
goto MENU


:CPP
cls
echo ==========================================
echo       C/C++ COMPILER INSTALLER
echo ==========================================

if not exist scripts\install_cpp.bat (
    echo [ERROR] C/C++ installer not found!
    pause
    goto MENU
)

call scripts\install_cpp.bat

pause
goto MENU


:MYSQL
cls
echo ==========================================
echo       MYSQL ENVIRONMENT CHECK
echo ==========================================

if not exist scripts\check_mysql.bat (
    echo [ERROR] MySQL detection script not found!
    pause
    goto MENU
)

call scripts\check_mysql.bat

goto MENU


:MYSQL_CUSTOM
cls
echo ==========================================
echo       MYSQL ENVIRONMENT CHECK
echo ==========================================

call scripts\check_mysql.bat

goto CUSTOM


:INSTALL_TOOL
echo.
echo Checking %~1...

call %~2 >nul 2>&1

if not errorlevel 1 (
    echo [SKIPPED] %~1 is already installed.
    set /a SKIPPED+=1
    >> "%LOG%" echo [SKIPPED] %~1
    exit /b 0
)

echo [INSTALLING] %~1...
echo Installing %~1 >> "%LOG%"

winget install --id "%~3" --exact --silent --accept-package-agreements --accept-source-agreements --disable-interactivity >> "%LOG%" 2>&1

if errorlevel 1 (
    echo [FAILED] %~1 installation failed.
    set /a FAILED+=1
    >> "%LOG%" echo [FAILED] %~1
    exit /b 0
)

echo Verifying %~1...

call %~2 >nul 2>&1

if errorlevel 1 (
    echo [WARNING] %~1 installed but verification failed.
    set /a FAILED+=1
    >> "%LOG%" echo [VERIFICATION FAILED] %~1
) else (
    echo [SUCCESS] %~1 installed and verified.
    set /a INSTALLED+=1
    >> "%LOG%" echo [SUCCESS] %~1
)

exit /b 0


:REPORT
echo.
echo ==========================================
echo          INSTALLATION REPORT
echo ==========================================
echo.
echo Newly installed : !INSTALLED!
echo Already present : !SKIPPED!
echo Failed checks   : !FAILED!
echo.
echo Log saved at: %LOG%
echo ==========================================
pause
goto MENU
