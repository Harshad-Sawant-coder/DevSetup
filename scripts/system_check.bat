
@echo off
setlocal

set "MISSING=0"

echo ========================================
echo       DEVSETUP SYSTEM DETECTION
echo ========================================

call :CHECK "Python" "python --version"
call :CHECK "Java" "java -version"
call :CHECK "Git" "git --version"
call :CHECK "Node.js" "node --version"
call :CHECK "PHP" "php --version"
call :CHECK "VS Code" "code --version"

echo.
echo ========================================
if "%MISSING%"=="0" (
    echo All requested tools are detected.
) else (
    echo Some tools are missing.
)
echo ========================================

exit /b %MISSING%

:CHECK
echo.
echo Checking %~1...

%~2 >nul 2>&1

if errorlevel 1 (
    echo [MISSING] %~1
    set "MISSING=1"
) else (
    echo [INSTALLED] %~1
)

exit /b 0
