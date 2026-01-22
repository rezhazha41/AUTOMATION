@echo off
REM ============================================
REM WSL2 + Kali Linux Setup Script
REM Run as Administrator!
REM ============================================

echo.
echo ===============================================
echo    WSL2 + Kali Linux Setup (Run as Admin)
echo ===============================================
echo.

REM Check for admin rights
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] This script requires Administrator privileges!
    echo         Right-click and select "Run as administrator"
    pause
    exit /b 1
)

echo [*] Step 1: Enabling Windows features...

echo [*] Enabling Virtual Machine Platform...
dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart

echo [*] Enabling Windows Subsystem for Linux...
dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart

echo.
echo [*] Step 2: Setting WSL2 as default...
wsl --set-default-version 2

echo.
echo ===============================================
echo [!] IMPORTANT: You must RESTART your computer!
echo ===============================================
echo.
echo After restart, run these commands:
echo.
echo   1. wsl --install -d kali-linux
echo   2. (Set username and password when prompted)
echo   3. sudo apt update ^&^& sudo apt upgrade -y
echo   4. sudo apt install kali-linux-headless -y
echo.
echo This will install all pentest tools!
echo ===============================================
echo.

choice /c YN /m "Restart computer now"
if %errorlevel% equ 1 shutdown /r /t 5

pause
