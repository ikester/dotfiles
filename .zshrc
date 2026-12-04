HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=10000
setopt EXTENDED_HISTORY HIST_EXPIRE_DUPS_FIRST HIST_IGNORE_DUPS \
  HIST_IGNORE_SPACE HIST_VERIFY SHARE_HISTORY

bindkey -e
autoload -Uz compinit
compinit -i

alias vi='nvim'
alias grep='grep --color=auto'
case $OSTYPE in
  darwin*) alias ls='ls -G' ;;
  linux*) alias ls='ls --color=auto' ;;
esac

if [[ -o zle && -t 0 && -t 1 ]] && (( $+commands[fzf] )); then
  source <(fzf --zsh)
fi

if (( $+commands[starship] )); then
  eval "$(starship init zsh)"
fi
