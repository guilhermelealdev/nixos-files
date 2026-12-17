{
  config,
  pkgs,
  inputs,
  ...
}:

let
  dotfiles = "${config.home.homeDirectory}/.config/nixos-files/dotfiles";

  mocktail-stable =
    inputs.mocktail.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs
      (old: {
        postInstall = (old.postInstall or "") + ''
          rm -f $out/share/applications/*.desktop
        '';
      });

  mocktail-nightly =
    inputs.mocktail-nightly.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs
      (old: {
        postInstall = (old.postInstall or "") + ''
          rm -f $out/share/applications/*.desktop
        '';
      });
in
{
  imports = [ inputs.walker.homeManagerModules.default ];

  home.username = "solverv";
  home.homeDirectory = "/home/solverv";
  home.stateVersion = "27.05";

  programs = {
    git = {
      enable = true;
      settings = {
        user = {
          name = "guilhermelealdev";
          email = "236849670+guilhermelealdev@users.noreply.github.com";
        };
        init.defaultBranch = "main";
        pull.rebase = true;
        push.autoSetupRemote = true;
      };
    };

    walker = {
      enable = true;
      runAsService = true;

      config = {
        close_when_open = true;
        theme = "noctalia-sharp";
        hotreload_theme = true;
        force_keyboard_focus = true;

        list.max_entries = 200;
        hide_action_hints = true;
        search.placeholder = " Search...";

        builtins = {
          hyprland_keybinds = {
            path = "~/.config/hypr/hyprland.conf";
            hidden = true;
          };

          applications = {
            launch_prefix = "uwsm app -- ";
            placeholder = " Search...";
            prioritize_new = false;
            context_aware = false;
            show_sub_when_single = false;
            history = false;
            icon = "";
            hidden = true;
          };

          bookmarks = {
            hidden = true;
            entries = [
              {
                label = "Omarchy - Github";
                url = "https://github.com/basecamp/omarchy";
                keywords = [
                  "omarchy"
                  "github"
                ];
              }
              {
                label = "Omarchy Manual";
                url = "https://manuals.omamix.org/2/the-omarchy-manual";
                keywords = [ "omarchy" ];
              }
            ];
          };

          calc = {
            name = "Calculator";
            icon = "";
            min_chars = 3;
            prefix = "=";
          };

          windows = {
            switcher_only = true;
            hidden = true;
          };

          clipboard.hidden = true;
          commands.hidden = true;
          custom_commands.hidden = true;

          emojis = {
            name = "Emojis";
            icon = "";
            prefix = ":";
          };

          symbols = {
            after_copy = "";
            hidden = true;
          };

          finder = {
            use_fd = true;
            cmd_alt = "xdg-open $(dirname ~/%RESULT%)";
            icon = "file";
            name = "Finder";
            preview_images = true;
            hidden = false;
            prefix = ".";
          };

          runner = {
            shell_config = "";
            switcher_only = true;
            hidden = true;
          };

          ssh.hidden = true;

          websearch = {
            switcher_only = true;
            hidden = true;
          };

          translation.hidden = true;
        };

        niri = {
          launch_on_empty_workspace = false;
          launch_on_startup = false;
          cmd_on_esc = "niri msg action focus-workspace-previous";
        };
      };
    };

    fish = {
      enable = true;
      shellAliases = {
        ll = "eza -1a --icons --group-directories-first";
        ls = "eza --icons --group-directories-first";
        lt = "eza --tree --level=2 --icons";
        clean = "sudo nix-collect-garbage -d";
        music = "yt-dlp -x --audio-format mp3 --audio-quality 0 -f bestaudio --embed-metadata --embed-thumbnail --output '%(title)s.%(ext)s' -P ~/Music";
      };
      functions = {
        rebuild = ''
          sudo nixos-rebuild switch --flake ~/.config/nixos-files#nixos
        '';
        update = ''
          set -l dir ~/.config/nixos-files
          sudo -v; or return
          cd $dir; or return
          nix flake update; or return
          sudo nixos-rebuild switch --flake $dir#nixos
        '';
      };
      interactiveShellInit = ''
        function fish_greeting
          fastfetch
        end
      '';
    };
  };

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    FILE_MANAGER = "luciole";
    QT_QPA_PLATFORM = "wayland;xcb";
    MOZ_DISABLE_RDD_SANDBOX = "1";
    XCURSOR_THEME = "Bibata-Modern-Classic";
    XCURSOR_SIZE = "24";
    XDG_ICON_THEME = "Papirus-Dark";
  };

  home.pointerCursor = {
    enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  gtk = {
    enable = true;
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      icon-theme = "Papirus-Dark";
      cursor-theme = "Bibata-Modern-Classic";
    };
  };

  xdg.enable = true;

  xdg.configFile = {
    "walker/themes".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/walker/themes";

    "fastfetch" = {
      source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/fastfetch";
      force = true;
    };
    "cava".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/cava";
    "nvim".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/nvim";
    "kitty".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/kitty";
    "yazi".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/yazi";
    "kew".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/kew";
    "niri/config.kdl".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/niri/config.kdl";
    "starship.toml".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/starship/starship.toml";
  };

  xdg.dataFile."icons/hicolor" = {
    source = "${mocktail-stable}/share/icons/hicolor";
    recursive = true;
  };

  home.packages = with pkgs; [
    adwaita-icon-theme
    hicolor-icon-theme
    papirus-icon-theme
    eza
    bat
    python3
    lua
    starship
    yt-dlp
    ffmpeg
    dbeaver-bin
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
    mocktail-stable
    mocktail-nightly
  ];

  xdg.desktopEntries = {
    mocktail-stable = {
      name = "Mocktail (stable)";
      comment = "Roblox compatibility runtime (Stable)";
      exec = "${mocktail-stable}/bin/mocktail";
      icon = "mocktail";
      terminal = false;
      categories = [ "Game" ];
    };

    mocktail-nightly = {
      name = "Mocktail (Nightly)";
      comment = "Roblox compatibility runtime (Nightly)";
      exec = "${mocktail-nightly}/bin/mocktail";
      icon = "mocktail";
      terminal = false;
      categories = [ "Game" ];
    };
  };

  systemd.user.paths.walker-noctalia-sync = {
    Unit.Description = "Sync Noctalia colors into walker noctalia-sharp theme";
    Path.PathModified = "%h/.config/walker/themes/noctalia/style.css";
    Install.WantedBy = [ "graphical-session.target" ];
  };

  systemd.user.services.walker-noctalia-sync = {
    Unit.Description = "Update walker noctalia-sharp colors from Noctalia";
    Service = {
      Type = "oneshot";
      ExecStart = "${pkgs.bash}/bin/bash -c 'head -n 10 %h/.config/walker/themes/noctalia/style.css > %h/.config/nixos-files/dotfiles/walker/themes/noctalia-sharp/style.css.tmp && tail -n +11 %h/.config/nixos-files/dotfiles/walker/themes/noctalia-sharp/style.css >> %h/.config/nixos-files/dotfiles/walker/themes/noctalia-sharp/style.css.tmp && mv %h/.config/nixos-files/dotfiles/walker/themes/noctalia-sharp/style.css.tmp %h/.config/nixos-files/dotfiles/walker/themes/noctalia-sharp/style.css'";
    };
  };
}
