#!/bin/bash

theme="kMenu"
dir="$HOME/.config/rofi"

# Path to your wallpaper folder
wallpaper_dir="$HOME/Wallpapers"

# Find image files
wallpaper=$(find "$wallpaper_dir" -type f \( -iname "*.jpg" -o -iname "*.png" \) | rofi -theme $dir/$theme -no-fixed-num-lines -dmenu -p "Choose wallpaper")

# If the user cancelled, exit
[ -z "$wallpaper" ] && exit

# Set the wallpaper using swww
swww img "$wallpaper" --transition-type any

