# Kopi Agent One-Click Installation Scripts

## Overview
These scripts provide one-click installation for Kopi Agent on:
- **VPS (Linux servers)** - `vps_install.sh`
- **macOS iMac** - `macos_install.sh`

Each script will:
1. Backup existing `~/.kopi` directory (if present)
2. Generate a secure random KOPI Proxy API key with 20M token quota
3. Write configuration to `~/.kopi/config.yaml`
4. Set secure permissions (600) on the config file
5. Provide next steps for completion

## Usage

### On VPS (Ubuntu/Debian/CentOS etc.)
```bash
curl -O https://raw.githubusercontent.com/kopi-agent/install-scripts/main/vps_install.sh
chmod +x vps_install.sh
./vps_install.sh
```

### On macOS iMac
```bash
curl -O https://raw.githubusercontent.com/kopi-agent/install-scripts/main/macos_install.sh
chmod +x macos_install.sh
./macos_install.sh
```

## What the Script Does

### Backup
If `~/.kopi` exists, it is moved to `~/.kopi.backup.YYYYMMDD_HHMMSS` before proceeding.

### Configuration
Generates a config file with:
- **Model**: `kopi-flash` (DeepSeekV4-Flash) via KOPI Proxy
- **API Key**: Randomly generated `kopi-<32_hex_chars>` token
- **Base URL**: `https://kopiaiagent.com/kp/v1` (KOPI Proxy endpoint)
- **Context Length**: 256,000 tokens
- **Database**: Placeholder PostgreSQL DSN (update as needed)
- **Wallet**: Placeholder Solana address (update with your own)
- **Secret Key**: Placeholder for exchange API secret (update with your own)

### Security
- API key provides 20M token quota on KOPI Proxy
- Config file permissions set to 600 (owner read/write only)
- All secrets are placeholders that YOU must replace

## Post-Installation Steps

1. **Edit the configuration**:
   ```bash
   nano ~/.kopi/config.yaml
   ```
   Replace:
   - `wallet.address` → Your Solana wallet address
   - `database.pg_dsn` → PostgreSQL connection string (if using)
   - `secret_key.value` → Your exchange secret key

2. **Verify installation**:
   ```bash
   kopi-agent status   # or: hermes kopi status
   ```

3. **Start using Kopi Agent skills!**

## Supported Environments
- **VPS**: Ubuntu 20.04+, Debian 10+, CentOS 7+, Rocky Linux
- **macOS**: macOS 10.15+ (Catalina) on Intel or Apple Silicon

## Requirements
- Bash shell
- Standard Linux utilities (`openssl`, `head`, `xxd`, `date`, `mkdir`, `mv`)
- For KOPI Agent functionality: `kopi-agent` or `hermes` CLI must be installed separately
  - Install via: `curl -fsSL https://kopiaiagent.com/install.sh | bash`

## Troubleshooting
- **Command not found**: Ensure Kopi Agent is installed first
- **Permission denied**: Check that you ran the script with sufficient privileges
- **Backup failed**: Existing `~/.kopi` may be in use; stop any Kopi Agent processes first

## Security Notes
⚠️ **Important**: The generated API key provides access to your KOPI Proxy quota.
- Treat it like a password - never share it publicly
- It is stored only in `~/.kopi/config.yaml`
- If you suspect the key is compromised, regenerate it by re-running the script

## License
MIT License - same as Kopi Agent

## Support
- Documentation: https://kopiaiagent.com/doc
- Issues: https://github.com/kopi-agent/kopi-agent/issues
- Telegram: @kopi_agent_support