#!/usr/bin/env bash
# Instala o ambiente: zsh + Oh My Zsh + plugins + Kitty, e liga os arquivos deste repositório.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Cria um link simbólico; se já existir um arquivo/pasta de verdade no destino, faz backup antes.
link() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    mv "$dest" "$dest.backup.$(date +%Y%m%d%H%M%S)"
    echo "Backup criado: $dest.backup.*"
  fi
  ln -sfn "$src" "$dest"
  echo "Link: $dest -> $src"
}

echo "==> Instalando pacotes (pede senha do sudo)"
sudo apt update
sudo apt install -y zsh kitty git curl

echo "==> Instalando Oh My Zsh"
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c \
    "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

echo "==> Instalando plugins externos"
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
for repo in zsh-autosuggestions zsh-syntax-highlighting; do
  [ -d "$ZSH_CUSTOM/plugins/$repo" ] || \
    git clone --depth 1 "https://github.com/zsh-users/$repo" "$ZSH_CUSTOM/plugins/$repo"
done

echo "==> Ligando arquivos de configuração"
link "$DOTFILES/zsh/.zshrc"                     "$HOME/.zshrc"
link "$DOTFILES/kitty"                          "$HOME/.config/kitty"
link "$DOTFILES/xdg/ubuntu-xdg-terminals.list"  "$HOME/.config/ubuntu-xdg-terminals.list"
link "$DOTFILES/xdg/xdg-terminals.list"         "$HOME/.config/xdg-terminals.list"

echo "==> Definindo zsh como shell padrão"
if [ "$(getent passwd "$USER" | cut -d: -f7)" != "$(command -v zsh)" ]; then
  chsh -s "$(command -v zsh)"
fi

echo
echo "Pronto! Faça logout e login para tudo valer."
echo "Fonte necessária: JetBrains Mono (https://www.jetbrains.com/lp/mono/)"
