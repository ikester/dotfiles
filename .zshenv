export EDITOR=nvim VISUAL=nvim
typeset -U path PATH

if [[ -r "$HOME/.cargo/env" ]]; then
  source "$HOME/.cargo/env"
fi

path=("$HOME/.local/bin" "${path[@]}")
