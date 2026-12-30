alias c="clear"
alias t="tmux"
alias ll="ls -al"
[[ -x "$HOME/script/ide.sh" ]] && alias tt="~/script/ide.sh"

# Use a widely supported terminal type for SSH sessions from Kitty on macOS.
if [[ $OSTYPE == darwin* && $TERM == xterm-kitty ]]; then
  alias ssh='TERM=xterm-256color ssh'
fi
