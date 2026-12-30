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
# Match macOS LSCOLORS=Gxfxcxdxbxegedabagacad before Oh My Zsh runs dircolors.
if [[ $OSTYPE == linux* ]]; then
  export LS_COLORS='di=1;36:ln=35:so=32:pi=33:ex=31:bd=34;46:cd=34;43:su=30;41:sg=30;46:tw=30;42:ow=30;43'
fi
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
