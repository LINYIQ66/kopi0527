# Kopi Customer Package

This package provides a ready-to-deploy Kopi Agent instance with:
- Full blockchain skills (Solana, EVM, Hyperliquid)
- Exchange and store components
- Pre-configured for 20M tokens via Kopi Proxy API Key

## 📦 Package Contents

```
kopi-customer-package/
├── skills/blockchain/       # 区块链全套 (Solana/EVM/Hyperliquid)
│   ├── solana/
│   ├── evm/
│   └── hyperliquid/
├── exchange/                # 交易所 + 落地页
├── store/                   # 数字商店 + 支付API
├── scripts/setup.sh         # 一键部署脚本
├── config.yaml              # 配置模板 (20M token限额)
└── README.md                # 文档
```

## 🔒 Security Note

All sensitive values have been replaced with placeholders:
- Wallet address: `YOUR_WALLET_ADDRESS`
- Database password: `CHANGE_ME`
- Secret Key: `CHANGE_YOUR_SECRET`
- API Key: `kopi-REPLACE_WITH_YOUR_KEY`

You must replace these with your actual values before use.

## 🚀 Deployment

```bash
tar xzf kopi-customer-package.tar.gz
cd kopi-customer-package
chmod +x scripts/setup.sh
./scripts/setup.sh
```

The setup script will prompt you for:
1. KOPI Proxy API Key (provides 20M tokens by default)
2. Solana Wallet Address
3. PostgreSQL DSN
4. Secret Key

After setup, review `~/.kopi/config.yaml` to ensure all values are correct.

## 📂 Directory Structure After Installation

Upon successful setup, the package contents will be copied to `~/.kopi/`:
- `~/.kopi/config.yaml` - Main configuration
- `~/.kopi/skills/` - Blockchain and other skills
- `~/.kopi/exchange/` - Exchange components
- `~/.kopi/store/` - Store components
- `~/.kopi/scripts/` - Setup and utility scripts

## ⚙️ Configuration

Edit `~/.kopi/config.yaml` to adjust:
- Model provider and API key
- Database connection
- Wallet address
- Secret key
- Any other Kopi Agent settings

## 🛠️ Troubleshooting

If you encounter issues:
1. Check the logs in `~/.kopi/logs/`
2. Verify the configuration file for typos
3. Ensure all required services (PostgreSQL, etc.) are running
4. Rerun the setup script if needed (it will back up existing configuration)

## 📞 Support

For support, please refer to the Kopi Agent documentation or contact your provider.