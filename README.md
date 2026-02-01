<table>
  <tr>
    <td><img src="assets/pfp.jpg" alt="profile picture" width="100"/></td>
    <td><h1>Anshul's Personal Dotfiles</h1></td>
  </tr>
</table>

This repository contains my personal configuration files for creating a cohesive and keyboard-driven user experience on Arch Linux. These dotfiles are managed using `chezmoi`, which symlinks them into their correct locations. The setup is centered around the BSPWM window manager, Neovim for text editing, and a suite of lightweight, powerful command-line utilities.

<p align="center">
  <img alt="OS" src="https://img.shields.io/badge/OS-Arch%20Linux-1793D1?logo=arch-linux&logoColor=white">
  <img alt="Display Server" src="https://img.shields.io/badge/DS-xorg-black?logo=xdotorg&logoColor=white">
  <img alt="Window Manager" src="https://img.shields.io/badge/WM-bspwm-df5689?logo=bspwm">
  <img alt="Shell" src="https://img.shields.io/badge/Shell-Bash-yellow?logo=gnu-bash&logoColor=white">
  <img alt="Terminal" src="https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/tchaikovsky1984/dotfiles/arch/assets/kitty_badge.json">
  <img alt="Editor" src="https://img.shields.io/badge/Editor-Neovim-57A143?logo=neovim&logoColor=white">
  <img alt="Managed with" src="https://img.shields.io/badge/Managed%20by-chezmoi-fd8956">
</p>

## Structure Explained

This repository uses a `chezmoi`-compatible naming convention:

-   `dot_*` files correspond to dotfiles in the `$HOME` directory (e.g., `dot_bashrc` becomes `~/.bashrc`).
-   `dot_config/` contains application configurations that reside in `~/.config/`.
-   `dot_local/bin/` contains executable scripts that are placed in `~/.local/bin/`.
-   Files prefixed with `executable_` have their executable bit set by `chezmoi` upon application.

## Configuration Breakdown

### Core Shell & System

-   **`.bash_profile`**: Executed for login shells. Its primary role is to source `.bashrc` if it exists.
-   **`.bashrc`**: The main configuration for interactive Bash shells. It sets up aliases, shell options, and the command prompt.
-   **`.gitconfig`**: Global configuration for Git. It defines user details, aliases for common commands, and other Git-related settings.
-   **`.xprofile`**: A script executed at the start of an X11 session. It is used to set environment variables and launch session-wide daemons or services.

### Desktop Environment

The desktop environment is a composite of several independent programs:

-   **`bspwm` (`bspwmrc`)**: A tiling window manager that represents windows as the leaves of a full binary tree. `bspwmrc` is the main configuration script that sets up workspaces, window rules, and properties like borders and gaps.
-   **`sxhkd` (`sxhkdrc`)**: A simple X hotkey daemon that works seamlessly with `bspwm`. The `sxhkdrc` file defines all the keyboard shortcuts for launching applications, managing windows, and controlling the system.
-   **`picom` (`picom.conf`)**: A lightweight compositor for X11. It is responsible for visual effects like window transparency, shadows, and fading, adding a modern aesthetic to the desktop without significant overhead.
-   **`polybar` (`config.ini`)**: A fast and easy-to-use status bar used to display system information. The configuration is modular and includes scripts for custom widgets like a CPU core graph. `launch.sh` is used to initialize the bar on all connected monitors.
-   **`dunst` (`dunstrc`)**: A minimal and customizable notification daemon. `dunstrc` controls the appearance, positioning, and behavior of desktop notifications.

### Terminal & Editor

-   **`kitty` (`kitty.conf`)**: A fast, feature-rich, GPU-based terminal emulator. The configuration defines the font, color scheme (`tokyo-night.conf`), and advanced features like custom tab bars (`tab_bar.py`).
-   **`nvim` (`init.lua`)**: A highly modular and extensible configuration for Neovim, built around the `lazy.nvim` plugin manager.
    -   **`lazy.lua`**: The core of the plugin management, specifying which plugins to load and when.
    -   `lazy-lock.json`: A lockfile that pins plugin versions for reproducible setups.
    -   `keymaps.lua`: Defines global and plugin-specific keybindings for a consistent editing experience.
    -   `plugins/`: Contains individual configuration files for each plugin, keeping the setup organized. This includes configurations for the LSP client (`lspconfig.lua`), file explorer (`nvim-tree.lua`), fuzzy finder (`telescope.lua`), Git integration (`gitgutter.lua`), and UI enhancements (`bufferline.lua`, `lualine.lua`).

### Utility Scripts

Located in `~/.local/bin/`, these scripts provide custom functionality:

-   **`battery-alert.sh`**: A script that likely runs in the background to monitor the system's battery level and sends a desktop notification when it is critically low.
-   **`desk.sh`**: A custom utility script. Its function could be related to managing desktop layouts, projects, or specific multi-monitor arrangements.
-   **`toggle-sleep.sh`**: A script probably bound to a hotkey to manually activate or temporarily disable the system's sleep/suspend behavior.

## Installation

1.  **Prerequisites**: Ensure all major components are installed on an Arch Linux system. This includes `bspwm`, `sxhkd`, `picom`, `polybar`, `kitty`, `neovim`, and `dunst`.
2.  **Install chezmoi**: Follow the official installation instructions for `chezmoi`.
3.  **Initialize**: Initialize `chezmoi` with this repository:
    ```bash
    chezmoi init https://github.com/tchaikovsky1984/dotfiles.git
    ```
4.  **Apply**: Review the proposed changes and apply the dotfiles:
    ```bash
    chezmoi apply
    ```
