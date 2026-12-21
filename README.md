# nixos-files

Configuração declarativa pessoal do **NixOS** gerenciada com **Nix Flakes** e **Home Manager**, focada em um ambiente leve e dinâmico baseado no compositor Wayland **Niri** e no ecossistema **Noctalia**.

> **Aviso:** Este repositório foi estruturado especificamente para a minha máquina e fluxo de trabalho (incluindo GPU NVIDIA legacy, variáveis de ambiente específicas e preferências pessoais). Não é recomendado instalá-lo diretamente sem revisar os arquivos antes.

## Principais Componentes

- **Sistema:** NixOS (kernel Zen) + Flakes + Home Manager
- **Compositor & Shell:** Niri + Noctalia (sincronização dinâmica de cores por wallpaper)
- **Launcher:** Walker (`noctalia-sharp`, tema com bordas afiadas e sincronizado ao Noctalia)
- **Editor:** Neovim (LazyVim integrado ao tema dinâmico do Noctalia com transparência)
- **Terminal & Shell:** Kitty + Fish + Starship + Fastfetch
- **Navegador & Arquivos:** Zen Browser, Luciole e Yazi
- **Cursores & Aparência:** Catppuccin Mocha Sky + FiraCode Nerd Font
- **IA:** OpenCode configurado com modelos NVIDIA NIM (módulo `ai.nix`)
- **Segredos:** sops-nix com age (`secrets.yaml` criptografado, não versionado em texto puro)

## Estrutura do Repositório

```text
~/.config/nixos-files/
├── flake.nix              # Entradas e outputs do sistema e Home Manager
├── configuration.nix      # Configuração base do sistema NixOS (host, rede, usuários, nix)
├── hardware-configuration.nix  # Hardware da máquina (sistemas de arquivos, dispositivos)
├── home.nix               # Pacotes, serviços de usuário e symlinks de dotfiles
├── secrets.yaml           # Segredos criptografados pelo sops (não versionar texto puro)
├── .sops.yaml             # Regras de criptografia do sops
├── .gitignore             # Ignora hardware, segredos e chaves de API
├── README.md
├── modules/               # Módulos NixOS
│   ├── ai.nix             # Configuração de IA / OpenCode
│   ├── apps.nix
│   ├── boot.nix
│   ├── desktop.nix
│   ├── development.nix
│   ├── gaming.nix
│   ├── hardware.nix
│   ├── noctalia.nix
│   ├── nvidia.nix
│   ├── services.nix
│   └── shell.nix
└── dotfiles/              # Arquivos linkados via mkOutOfStoreSymlink
    ├── cava
    ├── fastfetch
    ├── kew
    ├── kitty
    ├── niri
    ├── nvim
    ├── starship
    ├── walker
    └── yazi
```

## Como usar

Aplique a configuração no sistema:

```bash
sudo nixos-rebuild switch --flake ~/.config/nixos-files#nixos
```

Atualize entradas e reaplique:

```bash
cd ~/.config/nixos-files
nix flake update
sudo nixos-rebuild switch --flake .#nixos
```

## Validação

```bash
nix flake check
nixos-rebuild build --flake .#nixos
```

---

Mantenha `.gitignore`, `.sops.yaml` e `secrets.yaml` fora do versionamento de texto puro. O `hardware-configuration.nix` é específico desta máquina.
