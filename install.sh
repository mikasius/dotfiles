#!/bin/bash

# Dotfiles Installation Script
# This script installs all dotfiles using GNU Stow

set -e

echo "🚀 Dotfiles Installation Script"
echo "================================"
echo ""

# Check if stow is installed
if ! command -v stow &> /dev/null; then
    echo "❌ GNU Stow is not installed."
    echo "Please install it first:"
    echo "  - Ubuntu/Debian: sudo apt install stow"
    echo "  - Fedora: sudo dnf install stow"
    echo "  - Arch: sudo pacman -S stow"
    echo "  - macOS: brew install stow"
    exit 1
fi

echo "✅ GNU Stow is installed"

# Get script directory
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DOTFILES_DIR"

echo ""
echo "📁 Working directory: $DOTFILES_DIR"
echo ""

# List available dotfiles
echo "📦 Available configurations:"
for dir in */; do
    if [[ -d "$dir" && ! "$dir" == ".git/" ]]; then
        echo "   - ${dir%/}"
    fi
done
echo ""

# Ask what to install
echo "What would you like to install?"
echo "  1) All configurations"
echo "  2) Select individual configurations"
echo "  3) Uninstall all configurations"
read -p "Choose an option (1-3): " choice

case $choice in
    1)
        echo ""
        echo "🔧 Installing all configurations..."
        stow fish neovim tmux wezterm keymaps nvm
        echo ""
        echo "✅ All configurations installed successfully!"
        ;;
    2)
        echo ""
        echo "Select configurations to install (space-separated):"
        echo "Example: fish neovim tmux"
        read -p "> " configs
        
        if [ -n "$configs" ]; then
            echo ""
            echo "🔧 Installing selected configurations: $configs"
            stow $configs
            echo ""
            echo "✅ Selected configurations installed!"
        else
            echo "❌ No configurations selected."
            exit 1
        fi
        ;;
    3)
        echo ""
        echo "🗑️  Uninstalling all configurations..."
        stow -D fish neovim tmux wezterm keymaps nvm 2>/dev/null || true
        echo ""
        echo "✅ All configurations uninstalled!"
        ;;
    *)
        echo "❌ Invalid option. Please run the script again."
        exit 1
        ;;
esac

echo ""
echo "📝 Next steps:"
echo ""
echo "For Tmux:"
echo "  1. Start tmux: tmux"
echo "  2. Install TPM plugins: Ctrl+a, then I"
echo ""
echo "For Neovim:"
echo "  1. Start nvim: nvim"
echo "  2. Plugins will auto-install on first run"
echo ""
echo "Enjoy your new setup! 🎉"
