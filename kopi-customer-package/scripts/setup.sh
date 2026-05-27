#!/bin/bash
# Kopi Customer Package Setup Script
# This script sets up the Kopi Agent instance with the provided package.

set -e

PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
KOPI_DIR="$HOME/.kopi"

echo "=== Kopi Customer Package Setup ==="
echo "Package directory: $PACKAGE_DIR"
echo "Target Kopi directory: $KOPI_DIR"

# Backup existing Kopi directory if it exists and is not empty
if [ -d "$KOPI_DIR" ] && [ "$(ls -A $KOPI_DIR)" ]; then
    BACKUP_DIR="$KOPI_DIR.backup.$(date +%Y%m%d_%H%M%S)"
    echo "⚠️  Existing Kopi directory found. Backing up to: $BACKUP_DIR"
    mv "$KOPI_DIR" "$BACKUP_DIR"
fi

# Create Kopi directory
mkdir -p "$KOPI_DIR"

# Copy package contents to Kopi directory
echo "📦 Copying package files to $KOPI_DIR..."
cp -r "$PACKAGE_DIR"/* "$KOPI_DIR/"
# Note: This does not copy hidden files. We'll copy .env if exists separately.
if [ -f "$PACKAGE_DIR/.env" ]; then
    cp "$PACKAGE_DIR/.env" "$KOPI_DIR/"
fi
if [ -f "$PACKAGE_DIR/.kopi" ]; then
    # This is unlikely, but just in case
    cp -r "$PACKAGE_DIR/.kopi" "$KOPI_DIR/" 2>/dev/null || true
fi

# Configure config.yaml
CONFIG_FILE="$KOPI_DIR/config.yaml"
if [ ! -f "$CONFIG_FILE" ]; then
    echo "❌ Config template not found at $CONFIG_FILE"
    exit 1
fi

echo "🔧 Configuring Kopi Agent..."
echo "Please provide the following values:"

# Read user input
read -p "🔑 KOPI Proxy API Key (default 20M tokens): " API_KEY
API_KEY=${API_KEY:-kopi-REPLACE_WITH_YOUR_KEY}

read -p "💰 Solana Wallet Address: " WALLET_ADDRESS
WALLET_ADDRESS=${WALLET_ADDRESS:-YOUR_WALLET_ADDRESS}

read -p "🐘 PostgreSQL DSN (e.g., postgresql://user:pass@localhost:5432/kopi): " PG_DSN
PG_DSN=${PG_DSN:-postgresql://user:CHANGE_ME@localhost:5432/kopi}

read -p "🔐 Secret Key (for exchange/trading): " SECRET_KEY
SECRET_KEY=${SECRET_KEY:-CHANGE_YOUR_SECRET}

# Replace placeholders in config.yaml
echo "📝 Writing configuration to $CONFIG_FILE..."
sed -i \
    -e "s|kopi-REPLACE_WITH_YOUR_KEY|$API_KEY|g" \
    -e "s|YOUR_WALLET_ADDRESS|$WALLET_ADDRESS|g" \
    -e "s|CHANGE_ME|$(echo "$PG_DSN" | sed 's/[&/\]/\\&/g')|g" \
    -e "s|CHANGE_YOUR_SECRET|$SECRET_KEY|g" \
    "$CONFIG_FILE"

# Verify replacements
if grep -q "REPLACE_WITH_YOUR_KEY\|YOUR_WALLET_ADDRESS\|CHANGE_ME\|CHANGE_YOUR_SECRET" "$CONFIG_FILE"; then
    echo "⚠️  Warning: Some placeholders may not have been replaced. Please check $CONFIG_FILE"
else
    echo "✅ Configuration updated successfully."
fi

# Set up skills directory (if not already copied)
SKILLS_DIR="$KOPI_DIR/skills"
if [ ! -d "$SKILLS_DIR" ]; then
    echo "📁 Creating skills directory..."
    mkdir -p "$SKILLS_DIR"
    # Copy blockchain skills if they exist in package
    if [ -d "$PACKAGE_DIR/skills/blockchain" ]; then
        cp -r "$PACKAGE_DIR/skills/blockchain" "$SKILLS_DIR/"
        echo "📦 Blockchain skills copied."
    fi
fi

# Make sure the scripts are executable
chmod +x "$KOPI_DIR/scripts/"*.sh 2>/dev/null || true

echo ""
echo "🎉 Setup complete!"
echo ""
echo "Next steps:"
echo "1. Review and edit $CONFIG_FILE if needed"
echo "2. Start the Kopi Agent service (if not already running)"
echo "3. Verify the installation by checking logs or running a test"
echo ""
echo "📝 Note: The API key is set to provide 20M tokens by default (as per package)."
echo "   If your proxy uses a different key format, update the config accordingly."
echo ""