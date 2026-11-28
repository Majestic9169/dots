#!/usr/bin/env bash

CONFIG="./dotfiles.json"
CONFIG_DIR=".config"

read_dotfiles() {
  jq -r --arg dir "$CONFIG_DIR" '.dotfiles[] | 
    (.path // .name) as $p |
    [
      .name,
      $p,
      (.link // ("~/" + $dir + "/" + $p)),
      (.comment // "whats this for?")
    ] | @tsv' "$CONFIG"
}

link_package() {
  local src="./$2"
  local dest="$3"

  $1 "$src" "$dest"
}

while IFS=$'\t' read -r name src dest comment; do
  dest="${dest/#\~/$HOME}"

  # remove flag
  if [[ "$1" == "--remove" ]]; then
    rm -r "$dest"
    echo "[+++]: deleted $name's old config"
    continue;
  fi

  # warn if package doesn't exist
  if ! pacman -Qi "$name" &>/dev/null; then
    echo "WARN: $name is not installed ($comment)" >&2
    continue
  fi

  # copy or soft link
  if [[ "$1" == "--copy" ]]; then
    if ! link_package "cp -rT" "$src" "$dest"; then
      echo "ERROR: failed to copy $name" >&2
      continue;
    fi
  else
    if ! link_package "ln -srfn" "$src" "$dest"; then
      echo "ERROR: failed to link $name" >&2
      continue;
    fi
  fi

  echo "[+++]: $name linked to $dest ($comment)"
done < <(read_dotfiles)
