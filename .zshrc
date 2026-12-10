HISTFILE=~/.histfile
HISTSIZE=10000000
SAVEHIST=10000000
setopt notify

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(
    git
    zsh-syntax-highlighting
    mise
    aws
    brew
)

# Skip some of oh-my-zsh's aliases
zstyle ':omz:lib:directories' aliases no
zstyle ':omz:lib:bzr' aliases no

# Extra completion dirs, whichever exist on this machine (the (N/) qualifier
# drops missing ones). Must be set before oh-my-zsh runs compinit.
#   MacPorts zsh-completions, Homebrew (Apple Silicon / Intel), personal functions
fpath=(
    ~/.zfuncs(N/)
    /opt/local/share/zsh/site-functions(N/)
    /opt/homebrew/share/zsh/site-functions(N/)
    /usr/local/share/zsh-completions(N/)
    $fpath
)

source $ZSH/oh-my-zsh.sh

# Unset this from oh-my-zsh's defaults
unsetopt share_history

# Emacs-like bindings
bindkey -e

# https://github.com/ohmyzsh/ohmyzsh/issues/5642
disable r

unset LS_COLORS

ME=`hostname`
if [[ "$ME" == 'Ken-MacBook.local' ]]; then
    MCOL=white
else
    MCOL=green
fi

autoload -U is-at-least
if is-at-least 4.3.9; then
    autoload -Uz vcs_info
    zstyle ':vcs_info:*' formats '[%F{green}%30>…>%b%>>%f] '

    setopt prompt_subst
    precmd () { vcs_info }
fi

PROMPT="[%F{$MCOL}%U%m%u:%B%~%b%f] \${vcs_info_msg_0_}%# "
PROMPT2="%F{$MCOL}%^> %f"
RPROMPT=""

REPORTTIME=5

setopt extendedhistory
setopt incappendhistory

bindkey ^W kill-region

# ── Big-word navigation on Option+arrows ─────────────────────────
# oh-my-zsh sets WORDCHARS='' so default movement is small (bash-like).
# Use select-word-style to add whitespace-delimited big-word widgets
# for Option+arrows, leaving everything else (kills, Ctrl+arrows) small.
autoload -U select-word-style
select-word-style bash

# Create a couple aliases that can be styled independently
zle -N my-forward-big-word forward-word-match
zle -N my-backward-big-word backward-word-match
zstyle ':zle:my-forward-big-word' word-style whitespace
zstyle ':zle:my-backward-big-word' word-style whitespace

# Override default bindings for 'forward-word' and 'backward-word'
bindkey '^[f' my-forward-big-word
bindkey '^[F' my-forward-big-word
bindkey '^[b' my-backward-big-word
bindkey '^[B' my-backward-big-word

# 'cdr' is better than 'pushd', see http://info2html.sourceforge.net/cgi-bin/info2html-demo/info2html?(zsh)Recent%2520Directories
autoload -Uz chpwd_recent_dirs cdr add-zsh-hook
add-zsh-hook chpwd chpwd_recent_dirs


export PAGER=less
export EDITOR='emacs -nw'

for prog in src-hilite-lesspipe.sh ; do
    (( $+commands[$prog] )) || continue
    export LESSOPEN="| $prog %s"
    break
done

export LESS=-eiMqR


# Extra PATH dirs, whichever exist on this machine ((N/) drops missing ones).
# typeset -U keeps only the first copy of any duplicate entry.
typeset -U path
path=(
    ~/bin(N/)
    $path
    /usr/local/sbin(N/)
    ~/.local/bin(N/)
    /Applications/Gnucash.app/Contents/Resources/bin(N/)
)


# Copy $1 to $2/$1, where $1 can include nested directories
replicate () {
    src=$1
    dest=$2
    destdir=$(dirname $2/$1)
    mkdir -p $destdir
    cp -r $src $destdir
}

source ~/.aliases

unsetopt auto_name_dirs
unsetopt auto_pushd
unsetopt pushdminus
setopt   pushd_ignore_dups

autoload -U zmv

export GPG_TTY=$(tty)

if [[ $OSTYPE == darwin* ]]; then
    bindkey "^[[3~" delete-char
fi


# Case insensitive match
# zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'

# Group matches and describe.
zstyle ':completion:*:*:*:*:*' menu select
zstyle ':completion:*:matches' group 'yes'
zstyle ':completion:*:options' description 'yes'
zstyle ':completion:*:options' auto-description '%d'
zstyle ':completion:*:corrections' format ' %F{green}-- %d (errors: %e) --%f'
zstyle ':completion:*:descriptions' format ' %F{yellow}-- %d --%f'
zstyle ':completion:*:messages' format ' %F{purple} -- %d --%f'
zstyle ':completion:*:warnings' format ' %F{red}-- no matches found --%f'
zstyle ':completion:*:default' list-prompt '%S%M matches%s'
zstyle ':completion:*' format ' %F{yellow}-- %d --%f'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' verbose yes


if command -v pyenv 1>/dev/null 2>&1; then
    eval "$(pyenv init --path)"
    eval "$(pyenv init -)"
    eval "$(pyenv virtualenv-init - | sed s/precmd/chpwd/g)"
fi

eval "$(mise activate zsh)"

# Load NVM if it exists
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
