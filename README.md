<div align="center">

# Niri Dotfiles (CachyOS + Noctalia Shell)

**Scrollable Wayland desktop configuration on CachyOS Linux with Niri, Noctalia Shell, Kitty, Zsh, Fish, and Catppuccin Mocha.**

[![OS](https://img.shields.io/badge/OS-CachyOS%20%7C%20Arch%20Linux-00a88f?style=flat&logo=archlinux&logoColor=white)](https://cachyos.org)
[![Compositor](https://img.shields.io/badge/WM-Niri-585b70?style=flat&logo=wayland&logoColor=white)](https://github.com/YaLTeR/niri)
[![Shell](https://img.shields.io/badge/Shell-Zsh%20%7C%20Fish%20%7C%20Starship-89b4fa?style=flat&logo=gnubash&logoColor=white)](https://www.zsh.org)
[![Terminal](https://img.shields.io/badge/Terminal-Kitty-f38ba8?style=flat&logo=kitty&logoColor=white)](https://sw.kovidgoyal.net/kitty/)
[![Desktop Shell](https://img.shields.io/badge/Panel-Noctalia%20Shell-cba6f7?style=flat&logo=qml&logoColor=white)](https://noctalia.dev)
[![Theme](https://img.shields.io/badge/Theme-Catppuccin%20Mocha-fab387?style=flat&logo=curseforge&logoColor=white)](https://github.com/catppuccin/catppuccin)
[![License](https://img.shields.io/badge/License-MIT-a6e3a1?style=flat)](LICENSE)

<br/>

<img src="assets/desktop.png" alt="Desktop Showcase" width="100%" />

<br/><br/>

<img src="assets/fastfetch.png" alt="Fastfetch Terminal Showcase" width="100%" />

</div>

---

## Features and Workflow

- **Scrollable Tiling:** Niri arranges windows into dynamic columns along an infinite horizontal ribbon, avoiding the cramped splits of traditional grid tilers.
- **Screen Share Privacy Shield:** The `block-out-from "screencast"` rule turns password managers (Bitwarden, KeePassXC) and messaging apps into black boxes during Discord, Google Meet, or Zoom shares while keeping them fully legible on your local display.
- **Screencast Target Indicator:** Any window actively captured by an active video stream or recording tool displays a distinct red outline via `is-window-cast-target`.
- **Desktop Song Recognition:** Pressing `Mod + Shift + M` samples your PipeWire speaker sink using SongRec (Shazam CLI), copies the track name to the clipboard, and triggers a desktop notification.
- **Region Screen OCR:** Pressing `Mod + Shift + O` lets you drag a crop area via `slurp` and extracts text directly into the Wayland clipboard using Tesseract (configured for Arabic and English).
- **Media Controls:** Dedicated shortcuts for Spotify playback (`Mod + M` toggle, `Mod + .` next, `Mod + ,` previous) and background Holy Quran Radio streaming (`Mod + C`).
- **Quick Gemini Floating Chat:** Pressing `Mod + Space` launches or toggles a floating Helium web-app window for Gemini (`820x680`), pulling it to the active workspace when unfocused and closing only Gemini when focused.
- **Voice-to-Text Dictation:** Pressing `Mod + A` toggles local Handy speech-to-text transcription directly into the focused window.
- **Modular Zsh + `fzf-tab` Completions:** `ZDOTDIR` layout (`zsh/.config/zsh/`) with `fzf-tab` (fuzzy Tab completion with `eza` and `ps` previews), `zsh-vi-mode`, lazy-loaded NVM, `prompt-switch [old|default]` for live Starship theme toggling, and `comp-refresh` for zero-overhead static CLI completions (`kubectl`, `k9s`, `uv`, `gitleaks`, `zellij`, `bw`, `dive`, `xh`, `trip`, `zlib`, plus `aws_completer` and a patched `_networkmanager`).
- **Kitty Scrollback Search:** Pressing `Ctrl + Shift + F` inside Kitty overlays an interactive fuzzy search (`fzf`) over the full terminal history and output buffer.
- **DevSecOps Shell Utilities:** Custom Zsh and Fish utilities for system health, including cache cleaning (`clean`), RAM consumer inspection (`mem`), process hunting (`slay`), zombie process tracking (`zombies`), config integrity diffs (`pkgdiff`), and audio stream helpers (`tv-audio`).
- **Night Light:** Toggles `wlsunset` color temperature to 4000K with `Mod + N`.

---

## Hardware

Tested and daily-driven on:

| Component | Specification |
| :--- | :--- |
| **Model** | Lenovo Legion 5 15ARH7 (82RE) |
| **Processor** | AMD Ryzen 7 6800H (16 threads, up to 4.7 GHz) |
| **Integrated GPU** | AMD Radeon 680M |
| **Dedicated GPU** | NVIDIA GeForce RTX 3050 Mobile |
| **Memory** | 38 GB DDR5 |
| **Storage** | 2 TB PCIe Gen 4 NVMe SSD |
| **Built-in Screen** | 1920x1080 @ 165.00 Hz (eDP-2) |
| **External Monitor** | Lenovo L24i-4A 1920x1080 @ 100 Hz (DP-3) |

---

## Software Stack

| Component | Software | Config Location |
| :--- | :--- | :--- |
| **Compositor** | [Niri](https://github.com/YaLTeR/niri) | `niri/config.kdl`, `niri/cfg/*.kdl` |
| **Desktop Shell** | [Noctalia Shell](https://noctalia.dev) | `niri/noctalia.kdl` |
| **Terminal** | [Kitty](https://sw.kovidgoyal.net/kitty/) | `kitty/kitty.conf` |
| **Primary Shell** | [Zsh](https://www.zsh.org) (`ZDOTDIR`) | `zsh/.zshenv`, `zsh/.config/zsh/*.zsh` |
| **Secondary Shell** | [Fish](https://fishshell.com) | `fish/config.fish`, `fish/functions/` |
| **Prompt** | [Starship](https://starship.rs) | `zsh/.config/zsh/starship.toml`, `zsh/.config/starship.toml` |
| **File Manager** | [Luciole](https://github.com/noctalia-dev/luciole) + [Yazi](https://github.com/sxyazi/yazi) | `yazi/` |
| **Multiplexer** | [Zellij](https://zellij.dev) / [tmux](https://github.com/tmux/tmux) | `zellij/config.kdl`, `tmux/` |
| **Video Player** | [MPV](https://mpv.io) (uosc overlay) | `mpv/mpv.conf` |
| **Git & Containers** | [Lazygit](https://github.com/jesseduffield/lazygit) / [Lazydocker](https://github.com/jesseduffield/lazydocker) | `lazygit/config.yml`, `git/` |
| **System Info** | [Fastfetch](https://github.com/fastfetch-cli/fastfetch) | `fastfetch/config.jsonc` |

---

## Repository Structure

```text
.
├── assets/          # Screenshots for preview and documentation
├── bin/             # Standalone helper scripts (OCR, Shazam, Wi-Fi, clean, tv-audio, handy)
├── fastfetch/       # System information fetch layout
├── fish/            # Secondary Fish shell functions, aliases, and environment hooks
├── git/             # Git configuration
├── kitty/           # Terminal configuration and keybindings
├── lazygit/         # Git TUI styling
├── mpv/             # Media player configuration with uosc interface
├── niri/            # Compositor layout, keybindings, scripts, and window rules
├── packages/        # Local package patches (e.g. Noctalia Qt 6.12 compatibility)
├── qt6ct/           # Qt6 theming settings
├── tmux/            # tmux configuration
├── yazi/            # Yazi terminal file manager config
├── zellij/          # Terminal multiplexer layouts and options
└── zsh/             # GNU Stow Zsh package (.zshenv, modular .config/zsh/*.zsh, Starship themes)
```

---

## Keybindings

`Mod` refers to the **Super (Windows) key**.

### Applications and Quick Actions

| Keybinding | Action | Details |
| :--- | :--- | :--- |
| `Mod + Return` | Kitty Terminal | Opens terminal with Starship prompt |
| `Mod + R` | Application Launcher | Noctalia app search and launcher |
| `Mod + E` | File Manager | Opens Luciole |
| `Mod + Shift + E` | Emoji Picker | Noctalia emoji selection palette |
| `Mod + B` | Web Browser | Launches Helium (or Firefox fallback) |
| `Mod + O` | Obsidian | Launches personal notes vault |
| `Mod + Shift + O` | Screen OCR | Crops screen region and copies text to clipboard |
| `Mod + M` | Spotify Play/Pause | Toggles playback with track notification toast |
| `Mod + .` *(or `>`)* | Spotify Next | Skips track with desktop notification |
| `Mod + ,` *(or `<`)* | Spotify Previous | Previous track with desktop notification |
| `Mod + Shift + M` | Shazam SongRec | Identifies audio playing through speakers |
| `Mod + H` | Discord | Launches Vesktop client |
| `Mod + V` | Clipboard History | Opens CopyQ clipboard manager |
| `Mod + W` | Wallpaper Selector | Noctalia wallpaper picker |
| `Mod + Shift + W` | Window Switcher | Noctalia window search and focus |
| `Mod + S` | Noctalia Settings | Opens Noctalia settings panel |
| `Mod + I` | Control Center | Opens Noctalia quick control center |
| `Mod + A` | Voice Dictation | Toggles Handy speech-to-text transcription |
| `Mod + Space` | Quick Gemini Chat | Toggles floating Gemini web app on focused workspace |
| `Mod + N` | Night Light Toggle | Toggles wlsunset 4000K warm color temperature |
| `Mod + C` | Quran Radio | Toggles background Quran radio stream |
| `Mod + L` | Screen Lock | Locks session via Noctalia lockscreen |
| `Mod + Shift + Q` | Session Menu | Power off, reboot, and logout menu |

### Window Management and Navigation

| Keybinding | Action | Details |
| :--- | :--- | :--- |
| `Mod + Left / Right` | Focus Column | Moves focus to adjacent column |
| `Mod + Up / Down` | Focus Window | Moves focus vertically within column or tab |
| `Mod + Ctrl + Left / Right` | Move Column | Moves column left or right along ribbon |
| `Mod + Shift + Left / Right` | Focus Monitor | Moves focus between laptop (`eDP-2`) and external display (`DP-3`) |
| `Mod + Shift + Ctrl + Left / Right` | Move Column to Monitor | Sends focused column to adjacent display |
| `Mod + Ctrl + Scroll Up / Down` | Move Column Workspace | Shifts focused column up or down across workspaces |
| `Mod + Shift + T` | Tabbed Column | Toggles column between vertical split and tabs |
| `Mod + [` / `Mod + ]` | Consume / Expel Window | Pulls adjacent window into a tabbed group or pops focused window out |
| `Mod + D` | Preset Width | Cycles column width between 33%, 50%, and 67% |
| `Mod + F` | Maximize Column | Expands column to fill screen width |
| `Mod + Shift + C` | Center Column | Centers focused column on screen |
| `Mod + T` | Float Window | Toggles floating mode for current window |
| `Mod + Tab` | Workspace Overview | Zoomed out view of all columns and workspaces |
| `Mod + 1 .. 9` | Switch Workspace | Jumps directly to workspace 1 through 9 |
| `Mod + Shift + 1 .. 9` | Move to Workspace | Moves focused column to workspace 1 through 9 |
| `Print` | Quick Screenshot | Captures active monitor to clipboard |
| `Mod + Shift + S` | Interactive Screenshot | Opens Satty annotation tool |

### Terminal Shortcuts (Kitty)

| Keybinding | Action |
| :--- | :--- |
| `Ctrl + Shift + F` | Fuzzy search terminal output with fzf |
| `Ctrl + Enter` | Split pane horizontally |
| `Ctrl + Shift + Enter` | Split pane vertically |
| `Ctrl + Arrow Keys` | Move focus between split panes |
| `Ctrl + T` / `Ctrl + W` | Create new tab / Close active tab |

---

## Custom Shell Functions

These utilities are defined across `zsh/.config/zsh/` (`aliases.zsh`, `prompt.zsh`, `completions.zsh`), `fish/functions/`, and `bin/`:

| Command | Description |
| :--- | :--- |
| `prompt-switch [old\|default]` | Toggles Starship live between the custom single-line theme and the default two-line theme (persisted in `~/.config/zsh/.starship-mode`). |
| `comp-refresh` | Regenerates static Zsh completions in `~/.config/zsh/completions/` and rebuilds `zcompdump` + `zcompdump.zwc`. |
| `wifi-networks` | Scans local Wi-Fi networks and prints a table grouped by frequency (2.4, 5, 6 GHz). |
| `clean` | Cleans pacman cache, paru cache, pip, cargo, docker, and displays free disk space via `duf`. |
| `mem [N\|app]` | Prints RAM overview, GPU shared (GTT) and kernel breakdown, top memory consumers grouped by app using PSS, and safe kill/stop mode (`-k`, `-p`, `-w`). |
| `pkgdiff <file>` | Compares a modified system file against the clean upstream package version. |
| `slay` | Detects and terminates runaway processes consuming more than 90% CPU. |
| `zombies` | Finds zombie processes and prints their parent PID for cleanup. |
| `fast <command>` | Runs command under maximum CPU performance governor profile. |
| `dotenv [file]` | Exports variables from a `.env` file into current session. |
| `fif <query>` | Interactive ripgrep search with live `bat` preview that opens Neovim at the matched line. |
| `ex <archive>` | Universal archive extractor (`.zip`, `.tar.*`, `.7z`, `.rar`, `.bz2`, `.gz`). |
| `hl <pattern>` | Highlights matched text in color while keeping full output visible. |
| `kssh <host>` | Connects via SSH and clones Kitty terminfo to prevent broken remote terminal visuals. |
| `y` | Launches Yazi file manager and changes shell directory to current path on exit. |
| `lg` / `lzd` / `zj` | Launches Lazygit, Lazydocker, or Zellij. |

---

## Installation and Setup

### 1. Prerequisites

Ensure essential packages are installed on Arch Linux or CachyOS:

```bash
sudo pacman -S --needed \
    niri xwayland-satellite kitty zsh zsh-completions fish starship \
    stow fzf fd ripgrep bat eza zoxide duf yazi zellij lazygit \
    grim slurp wl-clipboard tesseract tesseract-data-eng tesseract-data-ara \
    songrec wlsunset satty
```

### 2. Clone the Repository

```bash
git clone https://github.com/Mhdomer/niri-dotfiles.git ~/dotfiles
```

### 3. Link Configurations with GNU Stow

From the repository directory, run `stow` targeting your home directory:

```bash
stow -v -t ~ zsh fish kitty niri fastfetch lazygit mpv zellij
```

> Zsh auto-clones its 5 plugins on first launch (`plugins.zsh`, including `fzf-tab`). Use `prompt-switch [old|default]` to toggle between the custom single-line Starship prompt and the simpler default prompt, and run `comp-refresh` anytime to regenerate CLI completions.

### 4. Link Shell Scripts

Link helper scripts to `~/.local/bin`:

```bash
mkdir -p ~/.local/bin
ln -sf ~/dotfiles/bin/* ~/.local/bin/
```

---

## Credits and License

- **License:** MIT License.
- **Foundations:** Initial inspiration and structure from [robaa12/niri-dotfiles](https://github.com/robaa12/niri-dotfiles).
- **Maintained by:** [Mohamed Makhlouf (Mhdomer)](https://github.com/Mhdomer).
