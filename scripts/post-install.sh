#!/usr/bin/env bash

# Install Flatpak apps
flatpak install -y flathub org.vinegarhq.Sober

# Clone repositories if they don't exist
if [ ! -d "$HOME/repos/meu-projeto" ]; then
  mkdir -p "$HOME/repos"
  git clone https://github.com/seu-usuario/meu-projeto.git "$HOME/repos/meu-projeto"
fi
