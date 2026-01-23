# 🔒 AI-Augmented Pentest Orchestrator

Python-based automated penetration testing tool with AI-powered vulnerability analysis and decision making. This tool uses Python to execute technical commands (scanning, exploiting) while AI acts as the "brain" to analyze context and suggest next steps.

---

## 🇮🇩 Dukungan Bahasa Indonesia
Program ini mendukung penuh interaksi dalam **Bahasa Indonesia**. 
- Laporan (HTML/PDF) dibuat dalam Bahasa Indonesia.
- AI memberikan saran dan analisis dalam Bahasa Indonesia.
- Interface CLI (Decision Engine) menggunakan instruksi Bahasa Indonesia.

---

## ⚠️ Legal Disclaimer

**This tool is for authorized security testing only.** Only use on systems you own or have explicit written permission to test. Unauthorized use is illegal. The developers are not responsible for any misuse or damage caused by this tool.

---

## 🚀 Fitur Utama

- **Automated Scanning** - Integrasi Nmap dengan fallback ke Python Socket Scanner jika Nmap tidak tersedia.
- **AI Analysis** - Didukung oleh GPT-4, Gemini, dan **Perplexity Sonar Pro** untuk identifikasi kerentanan secara real-time.
- **Human-in-the-Loop** - Workflow persetujuan untuk setiap tindakan eksploitasi berbahaya.
- **Dukungan Sonar Pro** - Integrasi dengan Perplexity API untuk data kerentanan terbaru dari internet.
- **Audit Logging** - Database SQLite mencatat setiap operasi untuk keperluan audit.
- **Report Generation** - Laporan HTML/PDF profesional dalam Bahasa Indonesia.

---

## 📦 Instalasi

1. **Clone Repository**
   ```bash
   git clone https://github.com/username/pentest-orchestrator.git
   cd pentest-orchestrator
   ```

2. **Setup Virtual Environment**
   ```bash
   python -m venv venv
   source venv/bin/activate  # atau venv\Scripts\activate di Windows
   ```

3. **Install Dependensi**
   ```bash
   pip install -r requirements.txt
   pip install -e .
   ```

4. **Konfigurasi Environment**
   ```bash
   cp .env.example .env
   # Edit .env dan masukkan API Key Anda (OpenAI, Gemini, atau Perplexity)
   ```

---

## ⚙️ Konfigurasi (.env)

```env
AI_PROVIDER=sonar_pro       # openai, gemini, sonar, sonar_pro
SONAR_API_KEY=pplx-xxx      # API Key Perplexity Anda
DEFAULT_MODE=recon          # stealth, aggressive, recon
AUTO_APPROVE=false          # DANGEROUS jika true
```

---

## 🎯 Penggunaan

Tool ini memiliki 12+ perintah utama. Gunakan `pentest-ai --help` untuk detail lengkap.

### 🛡️ Core Workflow
- **`full`** 🚀: Workflow lengkap (Scan → Recon → AI → Exploit → Report)
  ```bash
  pentest-ai full 192.168.1.1 --mode recon
  ```
- **`scan`** 🔍: Scanning network (Otomatis pakai socket scan jika Nmap tidak ada)
  ```bash
  pentest-ai scan 192.168.1.1 --ports 1-1000
  ```
- **`analyze`** 🧠: Analisis hasil scan menggunakan AI
  ```bash
  pentest-ai analyze 192.168.1.1
  ```

### 🔨 Pentest Tools
- **`web`** 🌐: Scanning web (WhatWeb, Nikto, Directory Discovery)
- **`bruteforce`** 🔓: Brute force SSH, FTP, MySQL, dll (Fallback ke Python native)
- **`enum`** 📋: Enumerasi layanan (SMB, SNMP, LDAP, DNS)
- **`tools`** 🔧: Cek status 35+ tools pendukung.

### ⚡ Exploitation
- **`exploit`** ⚡: Jalankan exploit manual dari database.
- **`list-exploits`** 📜: Lihat daftar exploit yang tersedia di database lokal.
- **`search`** 🔎: Cari exploit di Exploit-DB (searchsploit).

---

## 🏗️ Struktur Proyek

```
pentest_ai/
├── cli.py          # Interface CLI (Typer + Rich)
├── main.py         # Orchestrator utama
├── config.py       # Manajemen konfigurasi
├── ai_agent.py     # Integrasi AI (OpenAI/Gemini/Sonar)
├── decision.py     # Human-in-the-loop (Bahasa Indonesia)
├── reporter.py     # Pembuat laporan (Bahasa Indonesia)
└── ...
```

---

## 🛡️ Fitur Keamanan

- Semua saran eksploitasi divalidasi dengan database exploit lokal.
- Perintah berbahaya memerlukan konfirmasi manual.
- Audit trail lengkap di database SQLite.
- Export sesi untuk kepatuhan (compliance).

---

## 📄 Lisensi

Hanya untuk tujuan pengujian keamanan yang sah.
