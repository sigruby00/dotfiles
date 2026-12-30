# Resolve the real path behind the Stow symlink.
_dotfiles_zsh="${${(%):-%x}:A:h:h}/scripts/zsh"
source "$_dotfiles_zsh/environment.zsh"
source "$_dotfiles_zsh/plugins.zsh"
source "$_dotfiles_zsh/aliases.zsh"
unset _dotfiles_zsh

PROMPT='%n@%m:%F{cyan}%~%f$ '
bindkey -v
if [[ -r "$HOME/.zshrc.local" ]]; then
  source "$HOME/.zshrc.local"
fi
