#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
root=$(pwd -P)
cd "$root"
os=$(uname -s)
profile=
dry=0
deps=1
backup=0
for arg in "$@"; do
  case "$arg" in
    --minimal|--full) profile=${arg#--} ;;
    --dry-run) dry=1 ;;
    --links-only) deps=0 ;;
    --backup) backup=1 ;;
    -h|--help) echo 'install.sh [--full|--minimal] [--dry-run] [--links-only] [--backup]'; exit ;;
    *) echo "Unknown argument: $arg" >&2; exit 2 ;;
  esac
done
case "$os" in Darwin|Linux) ;; *) echo "Unsupported: $os" >&2; exit 1 ;; esac
config="$HOME/.config"
state="$config/dotfiles/profile"
if [[ -z "$profile" && -f "$state" ]]; then profile=$(cat "$state"); fi
if [[ -z "$profile" ]]; then
  profile=full
  if [[ "$os" = Linux ]] && { [[ -z "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] ||
    grep -aq 'Raspberry Pi' /proc/device-tree/model 2>/dev/null; }; then
    profile=minimal
  fi
fi
case "$profile" in full|minimal) ;; *) echo "Invalid profile: $profile" >&2; exit 1 ;; esac
echo "$os $(uname -m) / $profile"
run() {
  if (( dry )); then printf '  %q' "$@"; printf '\n'; else "$@"; fi
}
targets=(.zshrc .tmux.conf theme.tmux .config/nvim)
sources=(zsh/.zshrc tmux/.tmux.conf tmux/theme.tmux .config/nvim)
ignore='^(?!nvim$).*'
if [[ "$os" = Darwin ]]; then
  targets+=(.config/aerospace .config/kitty)
  sources+=(.config/aerospace .config/kitty)
  ignore='^(?!(nvim|aerospace|kitty)$).*'
fi
conflicts=()
for i in "${!targets[@]}"; do
  dest="$HOME/${targets[i]}"
  if [[ -e "$dest" || -L "$dest" ]]; then
    if [[ ! -L "$dest" || ! "$dest" -ef "$root/${sources[i]}" ]]; then
      echo "Conflict: $dest" >&2
      conflicts+=("${targets[i]}")
    fi
  fi
done
if (( ${#conflicts[@]} && !backup )); then
  echo "Review the paths above, then use --backup to move them aside." >&2
  exit 1
fi
if (( deps )); then source scripts/dependencies.sh; fi
if ! command -v stow >/dev/null && (( !dry )); then
  echo 'GNU Stow is required.' >&2; exit 1
fi
run mkdir -p "$config/dotfiles"
if (( ${#conflicts[@]} )); then
  saved="$HOME/.dotfiles-backups/$(date +%Y%m%d-%H%M%S)-$$"
  run mkdir -p "$saved/.config"
  for name in "${conflicts[@]}"; do run mv "$HOME/$name" "$saved/$name"; done
  echo "Backup: $saved"
fi
run stow -v -d "$root" -t "$HOME" --ignore='^\.DS_Store$' zsh tmux
run stow -v -d "$root" -t "$config" --ignore="$ignore" .config
if (( dry )); then echo "Would save $profile to $state"; exit; fi
for i in "${!targets[@]}"; do
  dest="$HOME/${targets[i]}"
  [[ -L "$dest" && "$dest" -ef "$root/${sources[i]}" ]] || { echo "Check $dest" >&2; exit 1; }
done
tmp=$(mktemp "$state.XXXXXX")
echo "$profile" > "$tmp"
mv "$tmp" "$state"
echo "Verified ${#targets[@]} links. Start a new zsh session."
