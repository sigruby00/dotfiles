# Sourced by install.sh after conflict checks.
packages=(git stow zsh tmux neovim fzf ripgrep)
if [[ "$os" = Darwin ]]; then
  for brew in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [[ -x "$brew" ]]; then export PATH="${brew%/*}:$PATH"; break; fi
  done
  command -v brew >/dev/null || { echo "Install Homebrew first." >&2; exit 1; }
  if [[ "$profile" = full ]]; then packages+=(node python); fi
  for package in "${packages[@]}"; do
    brew list --versions "$package" >/dev/null 2>&1 || run brew install "$package"
  done
else
  as_root=()
  if (( EUID != 0 )); then as_root=(sudo); fi
  if command -v apt-get >/dev/null; then
    if [[ "$profile" = full ]]; then packages+=(build-essential nodejs npm python3-venv unzip); fi
    run "${as_root[@]}" apt-get update
    run "${as_root[@]}" apt-get install -y "${packages[@]}"
  elif command -v pacman >/dev/null; then
    if [[ "$profile" = full ]]; then packages+=(base-devel nodejs npm python unzip); fi
    run "${as_root[@]}" pacman -S --needed "${packages[@]}"
  else
    echo "Install dependencies manually and run --links-only." >&2; exit 1
  fi
fi
clone_missing() {
  if [[ ! -e "$2" ]]; then
    run git clone --depth=1 "https://github.com/$1.git" "$2"
  fi
}
omz="${ZSH:-$HOME/.oh-my-zsh}"
custom="${ZSH_CUSTOM:-$omz/custom}"
clone_missing ohmyzsh/ohmyzsh "$omz"
for plugin in zsh-autosuggestions zsh-syntax-highlighting; do
  if [[ ! -f "$omz/plugins/$plugin/$plugin.plugin.zsh" ]]; then
    clone_missing "zsh-users/$plugin" "$custom/plugins/$plugin"
  fi
done
if [[ "$profile" = full && ! -s "${NVM_DIR:-$HOME/.nvm}/nvm.sh" ]]; then
  clone_missing nvm-sh/nvm "${NVM_DIR:-$HOME/.nvm}"
fi
clone_missing tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
clone_missing christoomey/vim-tmux-navigator "$HOME/.tmux/plugins/vim-tmux-navigator"
