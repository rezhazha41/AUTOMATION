# 🔒 AI-Augmented Pentest Orchestrator

Python-based automated penetration testing tool with AI-powered vulnerability analysis and decision making.

## ⚠️ Legal Disclaimer

**This tool is for authorized security testing only.** Only use on systems you own or have explicit written permission to test. Unauthorized use is illegal.

## 🚀 Features

- **Automated Scanning** - Nmap integration with multiple scan modes
- **AI Analysis** - GPT-4/Gemini powered vulnerability identification
- **Human-in-the-Loop** - Approval workflow for all exploitation actions
- **Anti-Hallucination** - Local exploit database validates AI suggestions
- **Audit Logging** - SQLite database tracks all operations
- **Report Generation** - Professional HTML/PDF reports

## 📦 Installation

```bash
# Clone/navigate to project
cd d:\PROJECT\AUTOMATION

# Create virtual environment
python -m venv venv
venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Copy and configure environment
copy .env.example .env
# Edit .env with your API keys
```

## ⚙️ Configuration

Edit `.env` file:

```env
AI_PROVIDER=openai          # or 'gemini'
OPENAI_API_KEY=sk-xxx       # Your OpenAI key
GEMINI_API_KEY=xxx          # Your Gemini key
DEFAULT_MODE=recon          # stealth, aggressive, recon
AUTO_APPROVE=false          # DANGEROUS if true
```

## 🎯 Usage

### Quick Scan
```bash
python -m pentest_ai.cli scan 192.168.1.1 --mode recon
```

### AI Analysis
```bash
python -m pentest_ai.cli analyze 192.168.1.1 --mode aggressive
```

### Full Workflow
```bash
python -m pentest_ai.cli full 192.168.1.1 --mode recon --ports 22,80,443
```

### Show Config
```bash
python -m pentest_ai.cli config
```

## 🏗️ Project Structure

```
pentest_ai/
├── cli.py          # CLI interface (Typer + Rich)
├── main.py         # Orchestrator
├── config.py       # Configuration management
├── scanner.py      # Nmap wrapper
├── parser.py       # Scan result parser
├── ai_agent.py     # AI integration (OpenAI/Gemini)
├── decision.py     # Human-in-the-loop approval
├── exploit.py      # Exploit execution engine
├── logger.py       # SQLite audit logging
├── reporter.py     # Report generation
└── utils.py        # Utilities
```

## 🔄 Workflow

1. **Init** - Load config, validate target
2. **Scan** - Run Nmap reconnaissance
3. **Parse** - Convert to structured JSON
4. **Think** - AI analyzes vulnerabilities
5. **Decide** - User approves/rejects actions
6. **Act** - Execute approved exploits
7. **Log** - Record all operations
8. **Report** - Generate findings report

## 🛡️ Safety Features

- All exploit suggestions are validated against local database
- Dangerous commands require explicit confirmation
- Full audit trail in SQLite database
- Session export for compliance

## 📄 License

For authorized security testing purposes only.
