#!/bin/bash

# Colors for the terminal
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Get the directory where the script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

echo -e "${BLUE}Starting your ZSH environment configuration...${NC}"

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# 1. Install Oh My Zsh if not present
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo -e "${YELLOW}[1/6] Oh My Zsh not found. Installing...${NC}"
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
    echo -e "${GREEN}[1/6] Oh My Zsh is already installed.${NC}"
fi

# 2. Install Powerlevel10k theme if not present
P10K_DIR="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
if [ ! -d "$P10K_DIR" ]; then
    echo -e "${YELLOW}[2/6] Powerlevel10k theme not found. Installing...${NC}"
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$P10K_DIR"
else
    echo -e "${GREEN}[2/6] Powerlevel10k is already installed.${NC}"
fi

# 3. Create symbolic links
echo -e "${GREEN}[3/6] Creating symbolic links...${NC}"
ln -sf "$PROJECT_ROOT/zsh/zshrc" "$HOME/.zshrc"
ln -sf "$PROJECT_ROOT/zsh/p10k.zsh" "$HOME/.p10k.zsh"

# 4. Prepare Starship directory
echo -e "${GREEN}[4/6] Preparing Starship directory...${NC}"
mkdir -p "$HOME/.config"

# 5. Install/Configure Starship
if command_exists starship; then
    echo -e "${GREEN}[5/6] Applying Starship preset...${NC}"
    starship preset catppuccin-powerline -o "$HOME/.config/starship.toml"
else
    echo -e "${YELLOW}[5/6] Starship not found. Installing via Homebrew...${NC}"
    if command_exists brew; then
        brew install starship
        starship preset catppuccin-powerline -o "$HOME/.config/starship.toml"
    else
        echo -e "${RED}Error: Homebrew not found. Please install Starship manually.${NC}"
    fi
fi

# 6. Final message
echo -e "${BLUE}--- Configuration completed! ---${NC}"
echo -e "Please run: ${GREEN}source ~/.zshrc${NC} or open a new terminal."
