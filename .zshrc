#################################################################################
# Interactive shell config — ~/.zshrc symlinks here. Aliases and functions live
# here rather than .zshenv because zsh expands aliases inside scripts, and
# .zshenv is sourced for every zsh invocation, interactive or not.
#################################################################################

################################################################################
# History (/etc/zshrc sets HISTSIZE=2000/SAVEHIST=1000 and loads before this
# file, so the overrides must happen here, not in .zshenv)
################################################################################

HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_ALL_DUPS
HISTORY_IGNORE='(ls|ls *|ll|cd|cd -|pwd|exit|date|* --help)'

################################################################################
# Aliases
################################################################################

# General
alias ls='ls -G'
alias ll='lsd -lA'
alias llt='lsd -la --tree --depth 2'
alias llt3='lsd -la --tree --depth 3'
alias ducks='du -sh * | sort -h'
alias path='echo $PATH | tr ":" "\n"'
alias reload='exec zsh'
alias edit="$EDITOR"

# Better replacements
alias cat='bat'
alias man='tldr'

# Mac
alias finder='open -a Finder .'
alias update='sudo softwareupdate -i -a; brew update; brew upgrade; mas upgrade; brew cleanup'
alias copy="tr -d '\n' | pbcopy"
alias cleanup="find . -type f -name '*.DS_Store' -ls -delete"
alias emptytrash="sudo rm -rfv /Volumes/*/.Trashes; sudo rm -rfv ~/.Trash"
alias battery='pmset -g batt'
alias caff='caffeinate -dims'    # keep the Mac awake until Ctrl-C (long installs, big uploads)
alias unquarantine='xattr -d com.apple.quarantine'    # un-gatekeep a downloaded binary

# Network
alias ip="dig +short myip.opendns.com @resolver1.opendns.com"
alias localip='ipconfig getifaddr en0'
alias ports='lsof -iTCP -sTCP:LISTEN -n -P'
alias whois="whois -h whois-servers.net"
alias flush="dscacheutil -flushcache"

# Tools
alias fs="stat -f \"%z bytes\""
alias imgdim='sips -g pixelHeight -g pixelWidth'
alias pubkey='pbcopy < ~/.ssh/id_ed25519.pub && echo "public key copied"'
alias ytmp3='yt-dlp -x --audio-format mp3'

################################################################################
# Functions
################################################################################

# Create a data URL from an image (works for other file types too, if you tweak the Content-Type afterwards)
dataurl() { echo "data:image/${1##*.};base64,$(openssl base64 -in "$1")" | tr -d '\n' }

# Kill whatever is listening on a port: killport 8000
killport() { kill -9 $(lsof -ti tcp:"$1"); }

# Quick Look a file from the terminal
ql() { qlmanage -p "$@" &>/dev/null; }

# Start an HTTP server from a directory, optionally specifying the port
function server() {
	local port="${1:-8000}"
	open "http://localhost:${port}/"
	python3 -m http.server "$port"
}

################################################################################
# Prompt (config lives in ~/.config/starship.toml)
################################################################################

command -v starship >/dev/null && eval "$(starship init zsh)"

################################################################################
# SSH keys — load passphrases from the macOS keychain
################################################################################

/usr/bin/ssh-add -q --apple-load-keychain
