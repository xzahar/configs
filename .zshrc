# ==============================================================================
# 1. ОКРУЖЕНИЕ И ПУТИ
# ==============================================================================
export EDITOR="nvim"
export LANG=en_US.UTF-8
export PATH="/home/xzahar/.local/bin:$PATH"

fastfetch
# Приветствие (Pokemon)
#if command -v pokemon-colorscripts &> /dev/null; then
#    pokemon-colorscripts -r
#fi

# ==============================================================================
# 2. НАСТРОЙКИ ИСТОРИИ И ИНТЕРФЕЙСА
# ==============================================================================
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt HIST_IGNORE_DUPS SHARE_HISTORY APPEND_HISTORY INC_APPEND_HISTORY

# Дополнения
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':completion:*' menu select

# ==============================================================================
# ИСПРАВЛЕНИЕ КЛАВИШ (Key Bindings)
# ==============================================================================
# Привязываем стандартные клавиши (Delete, Home, End и т.д.)
bindkey "^[[3~"  delete-char                     # Delete
bindkey "^[[H"   beginning-of-line               # Home
bindkey "^[[F"   end-of-line                     # End
bindkey "^[[1;5C" forward-word                   # Ctrl+Right
bindkey "^[[1;5D" backward-word                  # Ctrl+Left

# Если используются другие коды (зависит от терминала)
bindkey "^[[1~" beginning-of-line
bindkey "^[[4~" end-of-line

# ==============================================================================
# 3. МИНИМАЛИСТИЧНЫЙ PROMPT (С ПОДДЕРЖКОЙ GIT)
# ==============================================================================
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git:*' formats '%F{yellow}(%b)%f '
setopt PROMPT_SUBST
PROMPT='[%F{yellow}%n%f][%F{red}%~%f]${vcs_info_msg_0_} # '

# ==============================================================================
# 4. ЗАГРУЗКА ПЛАГИНОВ (РУЧНАЯ)
# ==============================================================================
ZSH_PLUGINS_DIR="$HOME/.zsh/plugins"

# Список ваших плагинов (перенесенных из OMZ)
MY_PLUGINS=(
    git zoxide dotenv archlinux branch colored-man-pages 
    command-not-found compleat composer copypath python 
    ssh sudo pip zsh-interactive-cd yii yii2 zsh-autosuggestions
)

for plugin in $MY_PLUGINS; do
    p_dir="$ZSH_PLUGINS_DIR/$plugin"
    if [[ -d "$p_dir" ]]; then
        # Инициализация zoxide (особый случай)
#       if [[ "$plugin" == "zoxide" ]]; then
#           if command -v zoxide &> /dev/null; then
#               eval "$(zoxide init zsh)"
#           fi
#           continue
#       fi

        # Стандартная загрузка остальных плагинов
        if [[ -f "$p_dir/$plugin.plugin.zsh" ]]; then
            source "$p_dir/$plugin.plugin.zsh"
        elif [[ -f "$p_dir/$plugin.zsh" ]]; then
            source "$p_dir/$plugin.zsh"
        elif [[ -f "$p_dir/_$plugin" ]]; then
            fpath=("$p_dir" $fpath)
        fi
    fi
done

# Подсветка синтаксиса (ставим в самый конец для корректной работы)
if [[ -f "$ZSH_PLUGINS_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]]; then
    source "$ZSH_PLUGINS_DIR/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
fi

# ==============================================================================
# 5. ФОНОВОЕ ОБНОВЛЕНИЕ
# ==============================================================================
_update_zsh_plugins_bg() {
    local last_upd="$HOME/.zsh/.last_update"
    if [[ ! -f "$last_upd" ]] || (( $(date +%s) - $(cat "$last_upd") > 604800 )); then
        (
            # Обновляем Git-репозитории
            for d in "$ZSH_PLUGINS_DIR"/*/; do
                [[ -d "$d/.git" ]] && git -C "$d" pull --quiet
            done
            # Установка отсутствующей подсветки
            if [[ ! -d "$ZSH_PLUGINS_DIR/zsh-syntax-highlighting" ]]; then
                git clone --depth 1 https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_PLUGINS_DIR/zsh-syntax-highlighting"
            fi
            date +%s > "$last_upd"
        ) &!
    fi
}
_update_zsh_plugins_bg

# ==============================================================================
# ZOXIDE 
# ==============================================================================
eval "$(zoxide init zsh)"

# ==============================================================================
# 6. ВАШИ АЛИАСЫ И ФУНКЦИИ
# ==============================================================================
alias -g p="pacman"
alias -g v="nvim"
alias -g melonds="Documents/melonDS/build/melonDS"
alias -g urlfinder="go/bin/urlfinder"
alias -g ls='lsd --color=auto'
alias -g ll='lsd -l --color=auto'
alias -g la='lsd -a --color=auto'
alias -g lla='lsd -la --color=auto'
alias zshconfig="nvim ~/.zshrc"
alias -g cat='bat'
alias -g c='z'
alias -g grep='rg'

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}
