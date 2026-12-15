{ config, pkgs, ... }:

{
  imports = [
    ./zsh.nix
    ./tmux.nix
    ./alacritty.nix
    ./rofi.nix
    ./btop.nix
    ./dunst.nix
    ./linkup.nix
    ./miku-cursor.nix
    ./gtk.nix
  ];

  home.username = "adam";
  home.homeDirectory = "/home/adam";
  home.stateVersion = "26.11";

  programs.quickshell = {
    enable = true;
    configs.default = ../config/quickshell;
    activeConfig = "default";
    systemd.enable = true;
  };

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "adam";
        email = "elshadore@proton.me";
      };
      init.defaultBranch = "master";
    };
  };

  services.mpd = {
    enable = true;
    musicDirectory = "${config.home.homeDirectory}/Music";
    dataDir = "${config.home.homeDirectory}/.config/mpd";
    dbFile = "${config.home.homeDirectory}/.config/mpd/database";
    network = {
      listenAddress = "localhost";
      port = 6969;
    };
    extraConfig = ''
      audio_output {
          type "pulse"
          name "PulseAudio output"
          mixer_type "software"
      }

      auto_update "yes"
    '';
  };

  systemd.user.services.cliphist = {
    Unit = {
      Description = "Clipboard history watcher";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = "${pkgs.wl-clipboard}/bin/wl-paste --type text --watch ${pkgs.cliphist}/bin/cliphist store";
      Restart = "always";
      RestartSec = 1;
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };

  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
      serif = [ "IosevkaNerdFontMono" ];
      sansSerif = [ "IosevkaNerdFontMono" ];
      monospace = [ "IosevkaNerdFontMono" ];
      emoji = [ "Noto Color Emoji" ];
    };
  };

  programs.kitty = {
    enable = true;
    settings = {
      font_family = "IosevkaNerdFontMono";
      symbol_font = "Noto Color Emoji";
      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";
      font_size = 11.0;
      enable_audio_bell = false;
      background_opacity = 0.9;
      linux_display_server = "wayland";
    };
    keybindings = {
      "shift+insert" = "paste_from_clipboard";
    };
  };

  services.hyprpaper = {
    enable = true;
    settings = {
      splash = false;
      wallpaper = {
        monitor = "*";
        path = "${config.home.homeDirectory}/puter/Pictures/pape1.jpg";
        fit_mode = "cover";
      };
    };
  };

  programs.opencode = {
    enable = true;
    settings = {
      "$schema" = "https://opencode.ai/config.json";
      permission.external_directory = "allow";
      instructions = [ "~/puter/ASTACK.md" ];
    };
    cli = {
      theme = {
        name = "system";
        mode = "system";
      };
    };
  };
}
