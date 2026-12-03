### oh-my-zsh stuff #####################
export ZSH=$HOME/.oh-my-zsh
ZSH_THEME="agnoster"

plugins=(git)
source $ZSH/oh-my-zsh.sh

# Highlight user@host when not on the Mac
if [[ -n $SSH_CLIENT || $OSTYPE != darwin* ]]; then
  AGNOSTER_CONTEXT_BG=102  # mid grey
  AGNOSTER_CONTEXT_FG=black
  SSH_ICON=$'\uf233'  # nf-fa-server
fi

# Agnoster's prompt_context, but only the first character of the username
prompt_context() {
  if [[ "$USERNAME" != "$DEFAULT_USER" || -n "$SSH_CLIENT" ]]; then
    local seg=$(prompt_segment "$AGNOSTER_CONTEXT_BG" "$AGNOSTER_CONTEXT_FG")
    # Icon flush against the segment start
    [[ -n $SSH_ICON ]] && seg="${seg% }$SSH_ICON  "
    echo -n "$seg%(!.%{%F{$AGNOSTER_STATUS_ROOT_FG}%}.)%1>>%n%>>@%m"
    CURRENT_BG=$AGNOSTER_CONTEXT_BG
  fi
}

# Agnoster's prompt, but type commands on the line below it
PROMPT='%{%f%b%k%}$(build_prompt)
%{%B%F{46}%}$%{%f%b%} '
### #####################################

# Use vim keybindings
bindkey -v
# Ctrl+W and Option+Backspace delete the previous word
bindkey -M viins '^W' backward-kill-word
bindkey -M viins '^[^?' backward-kill-word
# Option+Backspace does nothing in normal mode
bindkey -M vicmd '^[^?' beep
# Switch to normal mode 10 ms after Esc instead of 0.4 s
KEYTIMEOUT=1
# Block cursor in the theme's color in normal mode, blue bar in insert mode
autoload -Uz add-zle-hook-widget add-zsh-hook
cursor-shape() {
  if [[ $KEYMAP == vicmd ]]; then
    print -n '\e[2 q\e]112\a'
  else
    print -n '\e[6 q\e]12;#1e90ff\a'
  fi
}
add-zle-hook-widget keymap-select cursor-shape
add-zle-hook-widget line-init cursor-shape
# Programs like vim start with the normal block cursor
cursor-block() { print -n '\e[2 q\e]112\a' }
add-zsh-hook preexec cursor-block
# fix history not working in vim mode
#bindkey '^r' history-incremental-search-backward

export EDITOR=nvim

# basics
alias vim='nvim'
alias ag='rg -i'
alias f='rg --files | rg'
# apt installs bat as batcat
if command -v bat &> /dev/null; then
    alias cat='bat'
elif command -v batcat &> /dev/null; then
    alias cat='batcat'
fi

alias c='claude'
# spawn claude in a detached tmux session (no-op if it's already running);
# attach later with `tmux attach -t claude`
alias ct='tmux has-session -t =claude 2>/dev/null || tmux new-session -d -s claude claude rc'

alias grep='grep --color=auto'
# Directory color = bold blue (Ex). Safe because iTerm "brighten bold text" is OFF, so bold
# renders as bold-weight normal blue (#268bd2), not the grey Ansi 12. Rest are BSD ls defaults.
export CLICOLOR=1
export LSCOLORS='Exfxcxdxbxegedabagacad'
alias ls='ls -p --color=auto'
alias la='ls -A'
alias ll='ls -Ahl'

# git
alias ga='git add'
alias ga.='git add .'
alias gb='git branch' 
alias gc-="git checkout -"
alias gc="git commit"
alias gcm="git checkout main || git checkout master"
alias gcno="git commit --amend --no-edit"
alias gd="git diff"
alias gdc="git diff --cached"
alias gl="git log --oneline"
alias gll="git log"
alias gln="git log --oneline -n"
alias gs="git status -s"
alias gss="git status"
alias web="gh repo view --web"
alias dep='GH_PAGER= gh run view $(gh run list --limit 1 --json databaseId --jq ".[0].databaseId") --web'


alias s="cd ~/src"
alias sz="source ~/.zshrc"
alias v="vim ~/.vimrc"
alias z="vim ~/.zshrc"

vf() { local file=$(fzf --preview 'bat --color=always {}'); [[ -n "$file" ]] && vim "$file"; }

fuji() {
    if [[ -z "$1" ]]; then
        echo "Usage: fuji <filename>"
        return 1
    fi
    exiftool "$1" | rg -i "grain|film mode|white|highlight|shadow|clarity|color chrome|iso|Exposure Compensation|noise|saturation|Dynamic Range|Shutter Speed[ ]*:|Aperture Value" | sort
}


# allow tab completion in the middle of a word
setopt COMPLETE_IN_WORD

# never ever beep ever
setopt NO_BEEP

zstyle ':completion:*' menu select
# Color completion matches to mirror ls (LS_COLORS format, not BSD LSCOLORS).
# di = directories = bold blue (01;34); rest mirror LSCOLORS pairs. Overrides oh-my-zsh's empty default.
zstyle ':completion:*' list-colors 'di=01;34' 'ln=35' 'so=32' 'pi=33' 'ex=31'

export PATH="$HOME/.local/bin:$PATH"
if [ -f ~/.fzf.zsh ]; then source ~/.fzf.zsh; fi
