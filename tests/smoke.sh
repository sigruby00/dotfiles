#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd -P)
sandbox=$(mktemp -d)
trap 'rm -rf "$sandbox"' EXIT
cd "$sandbox"
mkdir bin
cat > bin/uname <<'SH'
#!/bin/sh
if [ "$1" = -s ]; then echo "$TEST_OS"; else /usr/bin/uname "$@"; fi
SH
chmod +x bin/uname
export PATH="$sandbox/bin:$PATH"
unset DISPLAY WAYLAND_DISPLAY ZSH ZSH_CUSTOM XDG_CONFIG_HOME XDG_DATA_HOME DOTFILES_PROFILE
for TEST_OS in Linux Darwin; do
  export TEST_OS HOME="$sandbox/$TEST_OS home"
  mkdir "$HOME"
  "$root/run_stow.sh" --dry-run
  [[ ! -e "$HOME/.config" ]]
  mkdir -p "$HOME/.config/kitty"
  echo local > "$HOME/.config/kitty/kitty.conf"
  echo original > "$HOME/.zshrc"
  if "$root/run_stow.sh"; then exit 1; fi
  [[ $(cat "$HOME/.zshrc") = original ]]
  "$root/run_stow.sh" --backup
  [[ $(cat "$HOME"/.dotfiles-backups/*/.zshrc) = original ]]
  [[ ! -e "$HOME/.config/.DS_Store" ]]
  if [[ "$TEST_OS" = Linux ]]; then
    [[ ! -L "$HOME/.config/kitty" && $(cat "$HOME/.config/kitty/kitty.conf") = local ]]
    [[ ! -L "$HOME/.config/aerospace" && $(cat "$HOME/.config/dotfiles/profile") = minimal ]]
  else
    [[ -L "$HOME/.config/kitty" && "$HOME/.config/kitty" -ef "$root/.config/kitty" ]]
    [[ $(cat "$HOME"/.dotfiles-backups/*/.config/kitty/kitty.conf) = local ]]
    [[ -L "$HOME/.config/aerospace" && $(cat "$HOME/.config/dotfiles/profile") = full ]]
  fi
  "$root/run_stow.sh" --minimal
  "$root/run_stow.sh"
  [[ $(cat "$HOME/.config/dotfiles/profile") = minimal ]]
  TERM=screen-256color zsh -fic 'source ~/.zshrc; [[ $TERM = screen-256color && $aliases[ll] = "ls -al" ]]'
  nvim --headless '+lua if not vim.o.number or package.loaded["ruby.lazy"] then vim.cmd("cquit") end' +qa
done
echo 'Smoke checks passed.'
