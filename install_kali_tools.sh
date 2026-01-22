#!/bin/bash
# ============================================
# Kali Linux Pentest Tools Installation Script
# Run inside WSL2 Kali Linux
# ============================================

echo ""
echo "==============================================="
echo "   Kali Linux Pentest Tools Installer"
echo "==============================================="
echo ""

# Update system
echo "[*] Updating system..."
sudo apt update && sudo apt upgrade -y

# Install essential pentest tools
echo "[*] Installing network scanning tools..."
sudo apt install -y nmap masscan rustscan

echo "[*] Installing web testing tools..."
sudo apt install -y nikto gobuster dirb wfuzz sqlmap
sudo apt install -y whatweb wpscan ffuf nuclei

echo "[*] Installing bruteforce tools..."
sudo apt install -y hydra medusa ncrack
sudo apt install -y john hashcat

echo "[*] Installing enumeration tools..."
sudo apt install -y enum4linux smbclient
sudo apt install -y snmp snmpwalk ldap-utils
sudo apt install -y dnsrecon sublist3r amass

echo "[*] Installing exploitation tools..."
sudo apt install -y metasploit-framework exploitdb

echo "[*] Installing additional utilities..."
sudo apt install -y curl wget git python3-pip
sudo apt install -y wordlists seclists

echo ""
echo "==============================================="
echo "[+] All tools installed successfully!"
echo "==============================================="
echo ""
echo "Available wordlists at:"
echo "  /usr/share/wordlists/"
echo "  /usr/share/seclists/"
echo ""
echo "Quick test commands:"
echo "  nmap --version"
echo "  hydra -h"
echo "  sqlmap --version"
echo "  msfconsole"
echo "==============================================="
