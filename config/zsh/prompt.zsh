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