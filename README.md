# dotfiles

Setup atual: Ubuntu 24.04, GNOME (Wayland), zsh e kitty. O setup antigo com Hyprland está em `hyprland/`.

| Caminho | Conteúdo |
|---|---|
| `.zshrc`, `.bashrc`, `.profile`, `.gitconfig` | Shell e Git |
| `.config/kitty/` | Terminal |
| `gnome/*.dconf` | Atalhos, aparência, dock e tiling |
| `gnome/extensoes.txt` | Extensões ativas |

## Dependências
oh-my-zsh, tema [typewritten](https://github.com/reobin/typewritten) em `~/.zsh/typewritten`, nvm e JetBrains Mono Nerd Font.

## Restaurar
Faça backup do que já existe antes de copiar.

```sh
cp .zshrc .bashrc .profile ~/
cp .gitconfig ~/   # ajuste nome e e-mail
mkdir -p ~/.config/kitty && cp .config/kitty/* ~/.config/kitty/

for f in gnome/*.dconf; do
  p=$(basename "$f" .dconf)
  case "$p" in
    desktop-*) p="desktop/${p#desktop-}" ;;
    shell-extensions-*) p="shell/extensions/${p#shell-extensions-}" ;;
    shell-keybindings) p="shell/keybindings" ;;
    settings-daemon-plugins-media-keys) p="settings-daemon/plugins/media-keys" ;;
  esac
  dconf load "/org/gnome/$p/" < "$f"
done
```
