#!/bin/bash

theme="kMenu"
dir="$HOME/.config/rofi"
rofi_command="rofi -theme $dir/$theme -no-fixed-num-lines"

whole="Whole Screen (Save)"
select="Select Area (Save)"
whole_cp="Whole Screen (Clipboard)"
select_cp="Select Area (Clipboard)"

options="$whole\n$select\n$whole_cp\n$select_cp"
uptime=$(uptime -p | sed -e 's/up //g')

# Set save directory
sv_dir="$HOME/Pictures/SS"
mkdir -p "$sv_dir"

chosen="$(echo -e "$options" | $rofi_command -p "Uptime: $uptime" -dmenu -lines 3 -selected-row 3)"

case $chosen in
    $whole)
        grim "$sv_dir/$(date +%Y-%m-%d_%H-%M-%S).png"
        ;;
    $select)
        grim -g "$(slurp)" "$sv_dir/$(date +%Y-%m-%d_%H-%M-%S).png"
        ;;
    $whole_cp)
        grim - | wl-copy
        ;;
    $select_cp)
        grim -g "$(slurp)" - | wl-copy
        ;;
esac
