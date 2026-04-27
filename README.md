# My Terminal Configuration

A professional ZSH environment configuration with a quick toggle between **Powerlevel10k** and **Starship**.

## Features

- **Dual Prompt Support**: Easily switch between Powerlevel10k and Starship.
- **Oh My Zsh Integrated**: Pre-configured with essential plugins.
- **Automated Setup**: A single script to install all dependencies and link configurations.
- **Clean Structure**: Organized directory for easy maintenance.

## Prerequisites

- **Zsh**: Should be your default shell.
- **Git**: For cloning themes and plugins.
- **Curl**: For downloading the install scripts.
- **Homebrew** (Optional): For automatic Starship installation on macOS.

## Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/your-username/my-terminal.git
   cd my-terminal
   ```

2. Run the setup script:
   ```bash
   chmod +x scripts/setup.sh
   ./scripts/setup.sh
   ```

3. Reload your shell:
   ```bash
   source ~/.zshrc
   ```

## Usage

### Switching Prompts

You can switch between prompts on the fly using these aliases:

- **Switch to Powerlevel10k**:
  ```bash
  use-p10k
  ```

- **Switch to Starship**:
  ```bash
  use-starship
  ```

## Folder Structure

```text
.
├── README.md           # This file
├── scripts/
│   └── setup.sh        # Automated installation script
└── zsh/
    ├── zshrc           # Main ZSH configuration
    └── p10k.zsh        # Powerlevel10k specific settings
```

## Troubleshooting

If you see an error like `source: no such file or directory: .../oh-my-zsh.sh`, make sure you have run the `scripts/setup.sh` script, as it handles the installation of Oh My Zsh.
