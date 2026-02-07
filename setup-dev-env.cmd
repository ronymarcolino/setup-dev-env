@echo off
:: Windows Development Environment Setup Script
:: This script installs common development tools via winget
:: Run as Administrator for best results

echo Starting Windows Development Environment Setup...
echo.

:: Check if winget is available
where winget >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: winget is not available. Please install the Windows App Installer first.
    echo You can get it from Microsoft Store or https://aka.ms/getwinget
    pause
    exit /b 1
)

echo Installing development applications...
echo.

:: C++ Compiler - Microsoft Visual Studio Build Tools
echo Installing Microsoft Visual Studio Build Tools (C++ compiler)...
winget install Microsoft.VisualStudio.2022.BuildTools --silent  --override "--wait --quiet --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
if %errorlevel% equ 0 (
    echo Successfully installed Visual Studio Build Tools
) else (
    echo WARNING: Failed to install Visual Studio Build Tools
)
echo.

:: Git
echo Installing Git...
winget install Git.Git --silent 
if %errorlevel% equ 0 (
    echo Successfully installed Git
) else (
    echo WARNING: Failed to install Git
)
echo.

:: Visual Studio Code
echo Installing Visual Studio Code...
winget install Microsoft.VisualStudioCode --silent 
if %errorlevel% equ 0 (
    echo Successfully installed Visual Studio Code
) else (
    echo WARNING: Failed to install Visual Studio Code
)
echo.

:: Windows Terminal
echo Installing Windows Terminal...
winget install Microsoft.WindowsTerminal --silent 
if %errorlevel% equ 0 (
    echo Successfully installed Windows Terminal
) else (
    echo WARNING: Failed to install Windows Terminal
)
echo.

:: Python
echo Installing Python...
winget install Python.Python.3.10 --silent 
if %errorlevel% equ 0 (
    echo Successfully installed Python
) else (
    echo WARNING: Failed to install Python
)
echo.

:: Node.js
echo Installing Node.js...
winget install OpenJS.NodeJS --silent
if %errorlevel% equ 0 (
    echo Successfully installed Node.js
) else (
    echo WARNING: Failed to install Node.js
)
echo.

:: 7-Zip
echo Installing 7-Zip...
winget install 7zip.7zip --silent
if %errorlevel% equ 0 (
    echo Successfully installed 7-Zip
) else (
    echo WARNING: Failed to install 7-Zip
)
echo.

:: Docker
echo Installing Docker...
winget install --id=Docker.DockerDesktop -e --silent
if %errorlevel% equ 0 (
    echo Successfully installed Docker
) else (
    echo WARNING: Failed to install Docker
)
echo.

:: Windows Subsystem for Linux (Optional)
echo.
set /p install_wsl="Do you want to install Windows Subsystem for Linux (WSL)? (y/n): "
if /i "%install_wsl%"=="y" (
    echo Installing WSL...
    winget install Microsoft.WSL --silent
    if %errorlevel% equ 0 (
        echo Successfully installed WSL
        echo Note: You may need to restart your computer and run 'wsl --install' to complete setup
    ) else (
        echo WARNING: Failed to install WSL
    )
)
echo.

echo Setup complete!
echo.
echo IMPORTANT:
echo 1. Restart your computer to ensure all installations take effect
echo 2. Open a new Command Prompt or PowerShell to verify installations
echo 3. You can verify C++ compiler by running: cl
echo 4. You can verify Git by running: git --version
echo.

pause