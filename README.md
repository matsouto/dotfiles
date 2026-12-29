# dotfiles

Setup atual: Ubuntu 24.04, GNOME (Wayland), zsh e kitty. O setup antigo com Hyprland está em `hyprland/`.

| Caminho | Conteúdo |
|---|---|
| `.zshrc`, `.bashrc`, `.profile`, `.gitconfig` | Shell e Git |
| `.config/kitty/` | Terminal |
| `gnome/*.dconf` | Atalhos, aparência, dock e tiling |
| `gnome/extensoes.txt` | Extensões ativas |

## Instalar

```sh
./install.sh
```

Instala zsh, kitty, oh-my-zsh, typewritten, nvm e JetBrains Mono Nerd Font, aplica os arquivos e os ajustes do GNOME e define o zsh como shell. O que já existia fica em cópias `.bak-<data>`. Pede a senha do `sudo`. O `.gitconfig` traz o nome e o e-mail do dono do repositório.
