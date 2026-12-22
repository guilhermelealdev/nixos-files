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

  opencodeTheme = {
    "$schema" = "https://opencode.ai/theme.json";
    defs = {
      primary = "{{colors.primary.default.hex}}";
      on_primary = "{{colors.on_primary.default.hex}}";
      secondary = "{{colors.secondary.default.hex}}";
      on_secondary = "{{colors.on_secondary.default.hex}}";
      tertiary = "{{colors.tertiary.default.hex}}";
      surface = "{{colors.surface.default.hex}}";
      on_surface = "{{colors.on_surface.default.hex}}";
      surface_variant = "{{colors.surface_variant.default.hex}}";
      on_surface_variant = "{{colors.on_surface_variant.default.hex}}";
      background = "none";
      on_background = "{{colors.on_surface.default.hex}}";
      error = "{{colors.error.default.hex}}";
      on_error = "{{colors.on_error.default.hex}}";
      outline = "{{colors.outline.default.hex}}";
      outline_variant = "{{colors.outline_variant.default.hex}}";
    };
    theme = {
      primary = {
        dark = "primary";
        light = "primary";
      };
      secondary = {
        dark = "secondary";
        light = "secondary";
      };
      accent = {
        dark = "primary";
        light = "primary";
      };
      error = {
        dark = "error";
        light = "error";
      };
      warning = {
        dark = "tertiary";
        light = "tertiary";
      };
      success = {
        dark = "secondary";
        light = "secondary";
      };
      info = {
        dark = "primary";
        light = "primary";
      };
      text = {
        dark = "on_surface";
        light = "on_surface";
      };
      textMuted = {
        dark = "on_surface_variant";
        light = "on_surface_variant";
      };
      background = {
        dark = "background";
        light = "background";
      };
      backgroundPanel = {
        dark = "surface_variant";
        light = "surface_variant";
      };
      backgroundElement = {
        dark = "surface_variant";
        light = "surface_variant";
      };
      border = {
        dark = "outline_variant";
        light = "outline_variant";
      };
      borderActive = {
        dark = "outline";
        light = "outline";
      };
      borderSubtle = {
        dark = "outline_variant";
        light = "outline_variant";
      };
      diffAdded = {
        dark = "secondary";
        light = "secondary";
      };
      diffRemoved = {
        dark = "error";
        light = "error";
      };
      diffContext = {
        dark = "surface_variant";
        light = "surface_variant";
      };
      diffHunkHeader = {
        dark = "surface_variant";
        light = "surface_variant";
      };
      diffHighlightAdded = {
        dark = "secondary";
        light = "secondary";
      };
      diffHighlightRemoved = {
        dark = "error";
        light = "error";
      };
      diffAddedBg = {
        dark = "surface_variant";
        light = "surface_variant";
      };
      diffRemovedBg = {
        dark = "surface_variant";
        light = "surface_variant";
      };
      diffContextBg = {
        dark = "surface_variant";
        light = "surface_variant";
      };
      diffLineNumber = {
        dark = "on_surface_variant";
        light = "on_surface_variant";
      };
      diffAddedLineNumberBg = {
        dark = "surface_variant";
        light = "surface_variant";
      };
      diffRemovedLineNumberBg = {
        dark = "surface_variant";
        light = "surface_variant";
      };
      markdownText = {
        dark = "on_surface";
        light = "on_surface";
      };
      markdownHeading = {
        dark = "primary";
        light = "primary";
      };
      markdownLink = {
        dark = "primary";
        light = "primary";
      };
      markdownLinkText = {
        dark = "secondary";
        light = "secondary";
      };
      markdownCode = {
        dark = "secondary";
        light = "secondary";
      };
      markdownBlockQuote = {
        dark = "surface_variant";
        light = "surface_variant";
      };
      markdownEmph = {
        dark = "secondary";
        light = "secondary";
      };
      markdownStrong = {
        dark = "primary";
        light = "primary";
      };
      markdownHorizontalRule = {
        dark = "surface_variant";
        light = "surface_variant";
      };
      markdownListItem = {
        dark = "primary";
        light = "primary";
      };
      markdownListEnumeration = {
        dark = "secondary";
        light = "secondary";
      };
      markdownImage = {
        dark = "primary";
        light = "primary";
      };
      markdownImageText = {
        dark = "secondary";
        light = "secondary";
      };
      markdownCodeBlock = {
        dark = "on_surface";
        light = "on_surface";
      };
      syntaxComment = {
        dark = "on_surface_variant";
        light = "on_surface_variant";
      };
      syntaxKeyword = {
        dark = "primary";
        light = "primary";
      };
      syntaxFunction = {
        dark = "secondary";
        light = "secondary";
      };
      syntaxVariable = {
        dark = "on_surface";
        light = "on_surface";
      };
      syntaxString = {
        dark = "secondary";
        light = "secondary";
      };
      syntaxNumber = {
        dark = "secondary";
        light = "secondary";
      };
      syntaxType = {
        dark = "primary";
        light = "primary";
      };
      syntaxOperator = {
        dark = "on_surface";
        light = "on_surface";
      };
      syntaxPunctuation = {
        dark = "on_surface_variant";
        light = "on_surface_variant";
      };
    };
  };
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
        {
          id = "lazyvim";
          enabled = true;
        }
      ];
    };
  };

  xdg.configFile."opencode/cli.json".text = builtins.toJSON {
    "$schema" = "https://opencode.ai/v2/cli.json";
    theme = {
      name = "matugen";
      mode = "dark";
    };
  };

  xdg.configFile."noctalia/templates.toml".text = ''
    [theme.templates.user.opencode_transparent]
    input_path = "$XDG_CONFIG_HOME/noctalia/templates/opencode.json"
    output_path = "$XDG_CONFIG_HOME/opencode/themes/matugen.json"
  '';

  xdg.configFile."noctalia/templates/opencode.json".text = builtins.toJSON opencodeTheme;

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
    colorScheme = "custom";
    customColorScheme = {
      text = "e2e2e2";
      subtext = "c6c6c6";
      "main" = "131313";
      "main-elevated" = "474747";
      "main-transition" = "474747";
      highlight = "cbcc58";
      "highlight-elevated" = "cbcc58";
      sidebar = "131313";
      player = "131313";
      card = "474747";
      shadow = "131313";
      "selected-row" = "cbcc58";
      button = "474747";
      "button-active" = "cbcc58";
      "button-disabled" = "919191";
      "tab-active" = "cbcc58";
      notification = "cbcc58";
      "notification-error" = "ffb4ab";
      equalizer = "cbcc58";
      misc = "c6c6c6";
      "play-button" = "cbcc58";
      "play-button-active" = "cbcc58";
      "progress-fg" = "cbcc58";
      "progress-bg" = "474747";
      heart = "ffb4ab";
      "pagelink-active" = "cbcc58";
      "radio-btn-active" = "cbcc58";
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
