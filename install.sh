#!/bin/sh
# Instala dependências e aplica os dotfiles (Ubuntu/GNOME). Arquivos existentes viram .bak-<data>.
set -eu
repo=$(cd "$(dirname "$0")" && pwd)
stamp=$(date +%Y%m%d%H%M%S)
NVM_VERSION=v0.40.4

sudo apt-get update
sudo apt-get install -y zsh git curl unzip vim kitty fontconfig

clone() { [ -d "$2" ] || git clone -q --depth 1 ${3:+--branch "$3"} "$1" "$2"; }
clone https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
clone https://github.com/reobin/typewritten.git "$HOME/.zsh/typewritten"
clone https://github.com/nvm-sh/nvm.git "$HOME/.nvm" "$NVM_VERSION"

fonts="$HOME/.local/share/fonts"
if [ ! -f "$fonts/JetBrainsMonoNerdFont-Regular.ttf" ]; then
  tmp=$(mktemp -d)
  curl -fsSL -o "$tmp/font.zip" https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip
  mkdir -p "$fonts"
  unzip -oq "$tmp/font.zip" '*.ttf' -d "$fonts"
  rm -rf "$tmp"
  fc-cache -f "$fonts"
fi

put() {
  cmp -s "$repo/$1" "$HOME/$1" && return 0
  mkdir -p "$(dirname "$HOME/$1")"
  [ ! -e "$HOME/$1" ] || mv "$HOME/$1" "$HOME/$1.bak-$stamp"
  cp "$repo/$1" "$HOME/$1"
}
for f in .zshrc .bashrc .profile .gitconfig; do put "$f"; done
for f in "$repo"/.config/kitty/*; do put ".config/kitty/${f##*/}"; done

if command -v dconf >/dev/null; then
  dconf dump /org/gnome/ > "$HOME/gnome.dconf.bak-$stamp"
  for f in "$repo"/gnome/*.dconf; do
    p=$(basename "$f" .dconf)
    case "$p" in
      desktop-*) p="desktop/${p#desktop-}" ;;
      shell-extensions-*) p="shell/extensions/${p#shell-extensions-}" ;;
      shell-keybindings) p="shell/keybindings" ;;
      settings-daemon-plugins-media-keys) p="settings-daemon/plugins/media-keys" ;;
    esac
    dconf load "/org/gnome/$p/" < "$f"
  done
fi

wall="$HOME/.local/share/backgrounds/wallpaper.jpg"
mkdir -p "${wall%/*}"
cp "$repo/wallpapers/wallpaper.jpg" "$wall"
if command -v gsettings >/dev/null; then
  gsettings set org.gnome.desktop.background picture-uri "file://$wall"
  gsettings set org.gnome.desktop.background picture-uri-dark "file://$wall"
  gsettings set org.gnome.desktop.background picture-options zoom
fi

zsh_path=$(command -v zsh)
[ "${SHELL:-}" = "$zsh_path" ] || chsh -s "$zsh_path"
echo "Pronto. Saia e entre de novo na sessão. Ajuste nome e e-mail em ~/.gitconfig se não forem os seus."
