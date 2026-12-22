export ZSH="${ZSH:-$HOME/.oh-my-zsh}"
ZSH_THEME=""
plugins=(git)
if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  for plugin in zsh-autosuggestions zsh-syntax-highlighting; do
    if [[ -r "${ZSH_CUSTOM:-$ZSH/custom}/plugins/$plugin/$plugin.plugin.zsh" ||
          -r "$ZSH/plugins/$plugin/$plugin.plugin.zsh" ]]; then
      plugins+=("$plugin")
    fi
  done
  unset plugin
  source "$ZSH/oh-my-zsh.sh"
fi
