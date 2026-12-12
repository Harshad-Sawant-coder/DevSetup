
@echo off
setlocal

title DevSetup - Academic Environment
echo ==========================================
echo      ACADEMIC ENVIRONMENT INSTALLER
echo ==========================================

if not exist config\requirements-academic.txt (
    echo [ERROR] Requirements file not found.
    exit /b 1
)

where python >nul 2>&1

if errorlevel 1 (
    echo [ERROR] Python is not installed or not in PATH.
    exit /b 1
)

echo.
echo [1/3] Checking Python...
python --version

echo.
echo [2/3] Upgrading pip...
python -m pip install --upgrade pip

if errorlevel 1 (
    echo [ERROR] Pip upgrade failed.
    exit /b 1
)

echo.
echo [3/3] Installing academic packages...

python -m pip install -r config\requirements-academic.txt

if errorlevel 1 (
    echo [ERROR] Some packages could not be installed.
    exit /b 1
)

echo.
echo ==========================================
echo ACADEMIC ENVIRONMENT READY!
echo ==========================================

echo.
echo Installed package information:
python -m pip list

pause
exit /b 0
