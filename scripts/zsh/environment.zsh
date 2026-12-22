# Keep the terminal and locale supplied by the login session.
typeset -U path PATH
if [[ -z "$HOMEBREW_PREFIX" ]]; then
  for brew_bin in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew; do
    if [[ -x "$brew_bin" ]]; then
      eval "$("$brew_bin" shellenv)"
      break
    fi
  done
  unset brew_bin
fi
export CLICOLOR=1
path=("$HOME/.local/bin" $path)
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
[[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"
[[ -r "$HOME/.fzf.zsh" ]] && source "$HOME/.fzf.zsh"
[[ -d "$HOME/.opencode/bin" ]] && path=("$HOME/.opencode/bin" $path)
if [[ -n "$HOMEBREW_PREFIX" && -d "$HOMEBREW_PREFIX/opt/ruby/bin" ]]; then
  path=("$HOMEBREW_PREFIX/opt/ruby/bin" $path)
  gem_bins=("$HOMEBREW_PREFIX"/lib/ruby/gems/*/bin(N/nOn))
  if (( $#gem_bins )); then
    path=("$path[1]" "$gem_bins[1]" "${path[@]:1}")
  fi
  unset gem_bins
fi
