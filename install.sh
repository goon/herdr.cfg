#!/usr/bin/env sh
# Source of truth for personal Herdr mods/layouts lives in ~/labs/herdrcfg.
# The live app loads from ~/.config/herdr-app, so link the clones in.
set -eu
src=$HOME/labs/herdrcfg
dst=$HOME/.config/herdr-app

link() {
  # link <source under herdrcfg> <target under ~/.config/herdr-app>
  if [ -e "$dst/$2" ] && [ ! -L "$dst/$2" ]; then
    echo "refusing to replace real path: $dst/$2" >&2
    exit 1
  fi
  ln -sfn "$src/$1" "$dst/$2"
  echo "linked $dst/$2 -> $src/$1"
}

link mods/files-edit mods/files-edit
link layouts/main-mine.json layouts/main-mine.json
