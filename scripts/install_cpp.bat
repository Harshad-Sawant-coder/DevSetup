
@echo off
setlocal

title DevSetup - C and C++ Compiler

set "MSYS=C:\msys64"
set "GCC_BIN=%MSYS%\ucrt64\bin"
set "BASH=%MSYS%\usr\bin\bash.exe"

echo ==========================================
echo       C / C++ COMPILER INSTALLER
echo ==========================================

:: Check whether GCC is already installed
if exist "%GCC_BIN%\gcc.exe" (
    echo [FOUND] GCC compiler already exists.
    goto VERIFY
)

:: Install MSYS2
where winget >nul 2>&1

if errorlevel 1 (
    echo [ERROR] Winget is not available.
    exit /b 1
)

echo.
echo Installing MSYS2...

winget install --id MSYS2.MSYS2 --exact ^
 --accept-package-agreements ^
 --accept-source-agreements ^
 --disable-interactivity

if errorlevel 1 (
    echo [ERROR] MSYS2 installation failed.
    exit /b 1
)

if not exist "%BASH%" (
    echo [ERROR] MSYS2 installation folder not found.
    exit /b 1
)

echo.
echo Updating MSYS2 package database...

"%BASH%" -lc "pacman -Syu --noconfirm"

echo.
echo Installing GCC toolchain...

"%BASH%" -lc "pacman -S --needed --noconfirm mingw-w64-ucrt-x86_64-gcc mingw-w64-ucrt-x86_64-gdb"

if errorlevel 1 (
    echo [ERROR] GCC installation failed.
    exit /b 1
)

:VERIFY
echo.
echo Verifying GCC...

if not exist "%GCC_BIN%\gcc.exe" (
    echo [ERROR] GCC executable not found.
    exit /b 1
)

"%GCC_BIN%\gcc.exe" --version
"%GCC_BIN%\g++.exe" --version

echo.
echo Configuring user PATH...

powershell -NoProfile -Command "$bin='C:\msys64\ucrt64\bin'; $p=[Environment]::GetEnvironmentVariable('Path','User'); if (($p -split ';') -notcontains $bin) { $new=if ([string]::IsNullOrWhiteSpace($p)) {$bin} else {$p.TrimEnd(';')+';'+$bin}; [Environment]::SetEnvironmentVariable('Path',$new,'User') }"

if errorlevel 1 (
    echo [WARNING] Could not update user PATH.
    echo Add %GCC_BIN% to PATH manually.
)

echo.
echo ==========================================
echo       C / C++ SETUP COMPLETED
echo ==========================================
echo Restart CMD to refresh PATH.
echo.
pause
exit /b 0
