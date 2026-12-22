#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
if [[ -n "$(git status --porcelain)" ]]; then
  echo 'Commit or stash local changes before updating.' >&2
  exit 1
fi
git pull --ff-only
exec ./run_stow.sh
