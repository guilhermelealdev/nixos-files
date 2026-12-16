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
          launch_on_empty_workspace = true;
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

  systemd.user.services.nvidia-overclock = {
    Unit = {
      Description = "Apply NVIDIA Overclock";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
    Service = {
      Type = "oneshot";
      Environment = "DISPLAY=:0";
      ExecStartPre = "${pkgs.xhost}/bin/xhost +SI:localuser:root";
      ExecStart = "/run/wrappers/bin/sudo DISPLAY=:0 ${pkgs.linuxPackages_zen.nvidiaPackages.legacy_580.settings}/bin/nvidia-settings -a '[gpu:0]/GPUGraphicsClockOffsetAllPerformanceLevels=50' -a '[gpu:0]/GPUMemoryTransferRateOffsetAllPerformanceLevels=100'";
    };
  };

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    FILE_MANAGER = "luciole";
    QT_QPA_PLATFORM = "xcb";
    LIBVA_DRIVER_NAME = "nvidia";
    MOZ_DISABLE_RDD_SANDBOX = "1";
  };

  home.pointerCursor = {
    enable = true;
    package = pkgs.catppuccin-cursors.mochaSky;
    name = "catppuccin-mocha-sky-cursors";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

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

  home.packages = [
    pkgs.eza
    pkgs.bat
    pkgs.python3
    pkgs.lua
    pkgs.starship
    pkgs.yt-dlp
    pkgs.ffmpeg
    pkgs.dbeaver-bin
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
