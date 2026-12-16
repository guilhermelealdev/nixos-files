# nixos-files

Configuração declarativa pessoal do **NixOS** gerenciada com **Nix Flakes** e **Home Manager**, focada em um ambiente leve e dinâmico baseado no compositor Wayland **Niri** e no ecossistema **Noctalia**.

> **Aviso:** Este repositório foi estruturado especificamente para a minha máquina e fluxo de trabalho (incluindo GPU NVIDIA legacy, variáveis de ambiente específicas e preferências pessoais). Não é recomendado instalá-lo diretamente sem revisar os arquivos antes.

## Principais Componentes

- **Compositor & Shell:** Niri + Noctalia (sincronização dinâmica de cores por wallpaper)
- **Launcher:** Walker (`noctalia-sharp`, tema com bordas afiadas e sincronizado ao Noctalia)
- **Editor:** Neovim (LazyVim integrado ao tema dinâmico do Noctalia com transparência)
- **Terminal & Shell:** Kitty + Fish + Starship + Fastfetch
- **Navegador & Arquivos:** Zen Browser, Luciole e Yazi
- **Cursores & Aparência:** Catppuccin Mocha Sky + FiraCode Nerd Font

## Estrutura do Repositório

```text
~/.config/nixos-files/
├── flake.nix          # Entradas e outputs do sistema e Home Manager
├── home.nix           # Configuração de pacotes, serviços de usuário e symlinks
├── configuration.nix  # Configuração base do sistema NixOS (hardware/boot/drivers)
└── dotfiles/          # Arquivos linkados via mkOutOfStoreSymlink (niri, nvim, walker, kitty, etc.)
```
