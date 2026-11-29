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
  alias update="sudo softwareupdate -i -a; brew update && brew upgrade -y && ~/.local/share/dotfiles-venv/bin/pip install -U"
else
  alias update="sudo apt-get update -y && sudo apt-get upgrade -y"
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