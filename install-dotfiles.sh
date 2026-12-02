#!/usr/bin/env bash

# Cria as pastas necessárias na ~/.config
mkdir -p ~/.config/{cava,kew,kitty,niri,nvim,rofi,yazi}

# Copia os arquivos
echo "Copiando dotfiles..."
cp -r ./dotfiles/cava/* ~/.config/cava/
cp -r ./dotfiles/kew/* ~/.config/kew/
cp -r ./dotfiles/kitty/* ~/.config/kitty/
cp -r ./dotfiles/niri/* ~/.config/niri/
cp -r ./dotfiles/nvim/* ~/.config/nvim/
cp -r ./dotfiles/rofi/* ~/.config/rofi/
cp -r ./dotfiles/yazi/* ~/.config/yazi/
cp ./dotfiles/starship/starship.toml ~/.config/starship.toml

echo "Dotfiles copiados com sucesso!"
