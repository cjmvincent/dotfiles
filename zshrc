###############################################################################
# Tmux                                                                        #
###############################################################################

if command -v tmux>/dev/null; then
 [[ ! $TERM =~ screen ]] && [ -z $TMUX ] && tmux
fi

COMPLETION_WAITING_DOTS="true"
ENABLE_CORRECTION="true"

###############################################################################
# Oh My Zsh                                                                   #
###############################################################################

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"
# update automatically without asking
zstyle ':omz:update' mode auto

export STARSHIP_CONFIG="$HOME/.dotfiles/config/starship/starship.toml" 
eval "$(starship init zsh)"

COMPLETION_WAITING_DOTS="true"
ENABLE_CORRECTION="true"
(( ${+ZSH_HIGHLIGHT_STYLES} )) || typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[path]=none
ZSH_HIGHLIGHT_STYLES[path_prefix]=none

plugins=(
  fzf
  git
  zsh-autosuggestions
  colored-man-pages
  zsh-syntax-highlighting
)

# if [ $(uname -s 2> /dev/null) = "Darwin" ]; then
# 	source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
# fi

source "$ZSH/oh-my-zsh.sh"

###############################################################################
# Aliases                                                                     #
###############################################################################

# Reload zsh
alias reload="source ~/.zshrc"

# LOL 
alias pls='sudo'

# List declared aliases, functions, paths
alias aliases="alias | sed 's/=.*//'"
alias functions="declare -f | grep '^[a-z].* ()' | sed 's/{$//'"
alias paths='echo -e ${PATH//:/\\n}'


# Navigating directories
alias .="cd ..; ls"
alias ..="cd ../..; ls"
alias ...="cd ../../..; ls"
alias home="cd ~"
alias dt="cd ~/Desktop"
alias doc="cd ~/Documents"
alias dl="cd ~/Downloads"
alias dotfiles="cd ~/.dotfiles"
alias apps="cd /Applications"
alias netops="cd ~/ansible/"
alias github="cd ~/Documents/GitHub"

alias x="exit"
alias c="clear"

# Git sliases
alias gadd="git add"
alias gcommit="git commit"
alias gpull="git pull"
alias gpush="git push"
alias gstatus="git status"

# Make ls do some convenient things
if command -v lsd >/dev/null; then
  alias ls='lsd -a'
fi

# Make cat be pretty
if command -v bat >/dev/null; then
  alias cat="bat"
elif command -v batcat >/dev/null; then
  alias cat="batcat"
fi

# Make grep pretty
alias grep="grep --color=auto"

# Confirm before overwriting files
alias cp='cp -i'
alias rm='rm -i'
alias mv='mv -i'

# Shortcuts for Docker
alias dc="docker-compose"

# Open working directory in vscode
alias code="code ."

# Shortcut for running Ansible playbooks as sudo
alias sap="sudo ansible-playbook"
alias ap="ansible-playbook"

# Packages update
if [[ "$OSTYPE" == darwin* ]]; then
  #alias update="sudo softwareupdate -i -a; brew update && brew upgrade; python3 -m pip install -U"
  alias update="brew update && brew upgrade; python3 -m pip install -U"
else
  alias update="sudo apt-get update -y && sudo apt-get upgrade -y; python3 -m pip install -U"
fi

# Lock the screen (when going AFK)
alias afk="/System/Library/CoreServices/Menu\ Extras/User.menu/Contents/Resources/CGSession -suspend"

## Some networking stuff
# Show current public IP information
alias whatsmyip="curl https://ipinfo.io"

# Test network speed with speediest-cli, but grep the stuff I actually want
alias whatsmyspeed="speedtest --secure | grep 'Download\|Upload'"

# Ping, but gotta go fash
alias fastping='ping -c 4 -s 2'

# Show LLDP neighhbor, requires lldpcli to be installed
alias lldp="sudo lldpcli show neighbors"

# FZF SSH 
fssh() {
  local host
  host=$(awk 'tolower($1)=="host" {for (i=2;i<=NF;i++) if ($i !~ /[*?]/) print $i}' ~/.ssh/config \
         | fzf --prompt='ssh> ' --height=40% --reverse) && ssh "$host"
}

(( ${+ZSH_HIGHLIGHT_STYLES} )) || typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[path]=none
ZSH_HIGHLIGHT_STYLES[path_prefix]=none

if [ $(uname -s 2> /dev/null) = "Darwin" ]; then
	source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# Starship
export STARSHIP_CONFIG="$HOME/.dotfiles/config/starship/starship.toml" 
eval "$(starship init zsh)"

# Yazi
export YAZI_CONFIG_HOME="$HOME/.config/yazi"

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# Created by `pipx` on 2026-10-12 23:24:23
export PATH="$PATH:/Users/cvincent/.local/bin"

unset LS_COLORS
