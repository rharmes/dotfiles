tap "darrylmorley/whatcable"
tap "qmk/qmk", trusted: true
tap "osx-cross/arm", trusted: true	# ARM cross-compilers — qmk dependency
tap "osx-cross/avr", trusted: true	# AVR cross-compilers — qmk dependency
tap "rharmes/tap"

# Fonts
cask "font-hack"			# Hack, the editor and terminal font
cask "font-hack-nerd-font"		# Hack patched with Nerd Font icons, for the terminal

# Better CLI tools
brew "bat"				# Clone of cat(1) with syntax highlighting and Git integration
brew "fd"				# Simple, fast and user-friendly alternative to find
brew "git-delta"			# Syntax-highlighting pager for git diff — wired up in .gitconfig
brew "difftastic"			# Structural diff that compares syntax trees — the `git dft` alias in .gitconfig
brew "glow"				# Render markdown in the terminal
brew "glances"				# Alternative to top/htop
brew "lsd"				# Clone of ls with colorful output, file type icons, and more
brew "tlrc"				# Official tldr client written in Rust
brew "yt-dlp"				# Feature-rich command-line audio/video downloader
brew "mole"				# Deep clean and optimize your Mac
brew "starship"				# Cross-shell prompt, configured in .config/starship.toml

# General development tools
# (Claude Code is installed via its native installer — see bootstrap.sh)
brew "gh"				# GitHub command-line tool
brew "node"				# Open-source, cross-platform JavaScript runtime environment
brew "php"				# General-purpose scripting language
brew "pipx"				# Execute binaries from Python packages in isolated environments
brew "ffmpeg"				# Play, record, convert, and stream select audio and video codecs
brew "webp"				# Image format providing lossless and lossy compression for web images
brew "gifsicle"				# GIF image/animation creator/editor
brew "backlog-md"			# Markdown‑native Task Manager & Kanban visualizer for any Git repository
npm "prettier"				# Opinionated code formatter.
npm "intelephense"			# PHP language server — Claude Code's php-lsp plugin shells out to it
npm "typescript-language-server"	# TS/JS language server — Claude Code's typescript-lsp plugin launches it
npm "typescript"			# tsserver, which typescript-language-server wraps (global fallback for projects without a local TS)
npm "playwright"			# Web automation for testing, scripting, and AI agents (formula was removed from homebrew-core)
brew "cliclick"				# Tool for emulating mouse and keyboard events

# Tools for Swift development
brew "swiftformat"			# Formatting tool for reformatting Swift code
brew "swiftlint"			# Tool to enforce Swift style and conventions
brew "xcodegen"				# Generate your Xcode project from a spec file and your folder structure

# Tools for TUI development
brew "vhs"				# Your CLI home video recorder
brew "lynx"				# Text-based web browser
brew "w3m"				# Pager/text based browser
npm "carbonyl"				# Chromium running inside your terminal

# Tools for Rust development
# (Rust itself is installed via rustup — see README; cargo entries need it first)
cargo "cargo-dist"

# Keyboard firmware
brew "python@3.13"			# qmk 1.1.8's bottled venv hardcodes this interpreter
brew "qmk/qmk/qmk", trusted: true	# QMK CLI — run `qmk setup` afterwards (expects QMK_HOME to be set)

# GUI apps — all computers
cask "google-chrome"			# Web browser
cask "1password"			# Password manager
cask "rectangle"			# Move and resize windows using keyboard shortcuts or snap areas
cask "logi-options+"			# Software for Logitech devices

# GUI apps — personal computers
cask "ableton-live-standard"		# Sound and music editor — authorize the license from ableton.com after install
cask "claude"				# Anthropic's official Claude AI desktop app
cask "bambu-studio"			# 3D model slicing software for 3D printers, maintained by Bambu Lab

# GUI apps — development
cask "nova"				# Panic's native macOS code editor
cask "xscope"				# Tools for measuring, inspecting & testing on-screen graphics and layouts

# GUI apps — work
cask "slack"				# Team communication and collaboration software
cask "zoom"				# Video communication and virtual meeting platform

# Mac App Store apps (sign in to the App Store first)
brew "mas"				# Mac App Store command-line interface
mas "Pixelmator Pro", id: 1289583905
mas "SDR Control for Icom", id: 1592313285
mas "Xcode", id: 497799835

# Installs from trusted taps
brew "rharmes/tap/roses", trusted: true			# A TUI RSS reader, backed by Feedbin.
cask "darrylmorley/whatcable/whatcable", trusted: true	# Menu bar app for USB-C cable diagnostics
