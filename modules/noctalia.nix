{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:

let
  dotfiles = "${config.home.homeDirectory}/.config/nixos-files/dotfiles";
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = [
    inputs.walker.homeManagerModules.default
    inputs.spicetify-nix.homeManagerModules.default
  ];

  xdg.configFile."noctalia/settings.json".text = builtins.toJSON {
    templates = {
      activeTemplates = [
        {
          id = "gtk";
          enabled = true;
        }
        {
          id = "kitty";
          enabled = true;
        }
        {
          id = "cava";
          enabled = true;
        }
        {
          id = "spicetify";
          enabled = true;
        }
        {
          id = "walker";
          enabled = true;
        }
        {
          id = "niri";
          enabled = true;
        }
        {
          id = "yazi";
          enabled = true;
        }
        {
          id = "starship";
          enabled = true;
        }
      ];
    };
  };

  programs.walker = {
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

  programs.spicetify = {
    enable = true;

    enabledExtensions = with spicePkgs.extensions; [
      adblock
      shuffle
      beautifulLyrics
      fullAppDisplay
      lastfm
      keyboardShortcut
      trashbin
      playNext
      volumePercentage
      history
      fullAlbumDate
      showQueueDuration
      hidePodcasts
    ];

    theme = spicePkgs.themes.text;
    colorScheme = "CatppuccinMocha";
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
