@echo off
REM ============================================
REM Pentest Tools Installer for Windows
REM ============================================

echo.
echo ===============================================
echo    Pentest Tools Installer for Windows
echo ===============================================
echo.

REM Check for admin rights
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] Please run as Administrator for full installation
    echo.
)

REM ============================================
REM 1. NMAP - Network Scanner
REM ============================================
echo [*] Checking Nmap...
where nmap >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] Nmap not found. 
    echo     Download from: https://nmap.org/download.html
    echo     Or install via winget: winget install Insecure.Nmap
    echo.
) else (
    echo [+] Nmap is installed
)

REM ============================================
REM 2. Python Tools via pip
REM ============================================
echo.
echo [*] Installing Python tools...

echo [*] Installing httpx (HTTP client)...
pip install httpx --quiet

echo [*] Installing dnspython...
pip install dnspython --quiet

echo [*] Installing requests-html...
pip install requests-html --quiet

echo [*] Installing beautifulsoup4...
pip install beautifulsoup4 lxml --quiet

echo [*] Installing paramiko (SSH library)...
pip install paramiko --quiet

echo [*] Installing impacket (SMB/AD tools)...
pip install impacket --quiet

echo [*] Installing pycryptodome...
pip install pycryptodome --quiet

REM ============================================
REM 3. Download Links for External Tools
REM ============================================
echo.
echo ===============================================
echo    Manual Installation Required:
echo ===============================================
echo.
echo [NETWORK SCANNING]
echo   Nmap:      https://nmap.org/download.html
echo   Masscan:   https://github.com/robertdavidgraham/masscan
echo   RustScan:  https://github.com/RustScan/RustScan/releases
echo.
echo [WEB TESTING]
echo   Nikto:     https://github.com/sullo/nikto
echo   Gobuster:  https://github.com/OJ/gobuster/releases
echo   FFUF:      https://github.com/ffuf/ffuf/releases
echo   Nuclei:    https://github.com/projectdiscovery/nuclei/releases
echo   SQLMap:    https://github.com/sqlmapproject/sqlmap
echo.
echo [BRUTE FORCE]
echo   Hydra:     https://github.com/vanhauser-thc/thc-hydra
echo              (Pre-built: https://github.com/maaaaz/thc-hydra-windows)
echo   Hashcat:   https://hashcat.net/hashcat/
echo   John:      https://www.openwall.com/john/
echo.
echo [EXPLOITATION]
echo   Metasploit: https://www.metasploit.com/download
echo.
echo ===============================================
echo [+] Installation script completed!
echo ===============================================
pause
