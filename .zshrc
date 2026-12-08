export EDITOR="nvim"
export SUDO_EDITOR="nvim"
export LANG=en_US.UTF-8
export PATH="/home/xzahar/.local/bin:$PATH"
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""

# CASE_SENSITIVE="true"
# HYPHEN_INSENSITIVE="true"
ENABLE_CORRECTION="true"

#zstyle ':omz:update' mode auto      # update automatically without asking
#zstyle ':omz:update' frequency 13

# ==============================================================================
# PLUGINS 
# ==============================================================================
ZSH_CUSTOM=~/.zsh
plugins=(
	colored-man-pages
	ssh
	sudo
	zsh-syntax-highlighting
	zsh-autosuggestions
)

source $ZSH/oh-my-zsh.sh

# ==============================================================================
# PROMT 
# ==============================================================================
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats '%F{yellow(%b)%f'
setopt PROMPT_SUBST
PROMPT='%B{%F{blue}%n@%m%f} {%F{red}%~%f}${vcs_info_msg_0_} %#%b '

# ==============================================================================
# ZOXIDE 
# ==============================================================================
eval "$(zoxide init zsh)"

# ==============================================================================
# ALIASES
# ==============================================================================
alias -g p="pacman"
alias -g nv="nvim"
#non_repo_apps
alias -g melonds="Documents/melonDS/build/melonDS"
alias -g urlfinder="go/bin/urlfinder"
#ls aliases
alias -g l='lsd'
alias -g ll='lsd -l'
alias -g lh='lsd -lh'
alias -g la='lsd -a'
alias -g lla='lsd -lha'
#other aliases
alias zshconfig="nvim ~/.zshrc"
alias -g c='z'
alias -g tweakpng='~/Downloads/tweakpng-1.4.6/x86/tweakpng.exe'
alias -g decode_spaces='~/Documents/Projects/decode_spaces/target/release/decode_spaces'
alias -g oc='opencode'
alias -g vortix='sudo vortix'

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}
