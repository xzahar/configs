#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='lsd --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
. "$HOME/.cargo/env"
eval "$(zoxide init bash)"


# Added by Antigravity CLI installer
export PATH="/home/xzahar/.local/bin:$PATH"
