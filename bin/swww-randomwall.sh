#!/usr/bin/env bash

# Set the path to the wallpapers directory
THEME=animegirls
wallpapersDir="$HOME/Wallpapers/$THEME"

# Get a list of all image files in the wallpapers directory
shopt -s nullglob nocaseglob
wallpapers=("$wallpapersDir"/*.{jpg,jpeg,png,webp,gif})
shopt -u nullglob nocaseglob

# Select a random wallpaper from the array
wallpaperIndex=$(( RANDOM % ${#wallpapers[@]} ))
selectedWallpaper="${wallpapers[$wallpaperIndex]}"

# env variables to control transition
AWWW_TRANSITION_DURATION=1
AWWW_TRANSITION=random

# Update the wallpaper using the swww img command
echo "[~] Selected Wallpaper is "$selectedWallpaper""
awww img "$selectedWallpaper" --transition-duration "${AWWW_TRANSITION_DURATION}" -t "${AWWW_TRANSITION}"
wal -i "$selectedWallpaper"
# killall -SIGUSR2 waybar
# cp ~/.cache/wal/config ~/.config/cava/config
# pkill -USR2 cava
