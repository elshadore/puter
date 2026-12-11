{ config, pkgs, ... }:

let
  inherit (config.lib.formats.rasi) mkLiteral;
in
{
  home.username = "adam";
  home.homeDirectory = "/home/adam";
  home.stateVersion = "26.11";

  programs.bash = {
    enable = true;
    shellAliases = {
      cls = "tput reset";
      ls = "ls --color=auto";
      ll = "ls -lah";
      grep = "grep --color=auto";
      tmux = "tmux -2";
    };
    initExtra = ''
      git_prompt_status() {
          local branch
          branch=$(git symbolic-ref --short HEAD 2>/dev/null)
          if [ -z "$branch" ]; then
              return
          fi

          local status=""
          if ! git diff --quiet 2>/dev/null; then
              status="''${status}*"
          fi
          if [ -n "$(git ls-files --others --exclude-standard 2>/dev/null)" ]; then
              status="''${status}?"
          fi

          echo "$branch''${status}"
      }

      prompt_status() {
          local prompt='''[\[\e[36m\]λ\[\e[0m\]:\[\e[34m\]\w'''
          local gitout=$(git_prompt_status)

          if [ -z "$gitout" ]; then
              prompt="''${prompt}\[\e[0m\]]\n> "
          else
              prompt="''${prompt}\[\e[0m\]@\[\e[32m\]''${gitout}\[\e[0m\]]\n> "
          fi

          PS1=''${prompt}
      }

      export PROMPT_COMMAND=prompt_status

      export _JAVA_AWT_WM_NONREPARENTING=1

      export XDG_CONFIG_HOME=''${HOME}/.config
      export XDG_CACHE_HOME=''${HOME}/.cache
      export XDG_DATA_HOME=''${HOME}/.local/share
      export XDG_STATE_HOME=''${HOME}/.local/state

      export PATH=''${PATH}:~/bin
      export PATH=''${PATH}:~/.local/bin
      export PATH=''${PATH}:~/puter/scriptz
      export PATH=''${PATH}:~/.cargo/bin
      export LSP_USE_PLISTS=true
      export EDITOR="emacsclient -c -a emacs"
      export VISUAL="emacsclient -c -a emacs"
      export TERMINAL="alacritty"
      export BROWSER="firefox"
      export DOTNET_CLI_TELEMETRY_OPTOUT=1
      export LESSHISTFILE=".history"

      export GOPATH=$HOME/go
      export PATH=$PATH:/usr/local/go/bin:$GOPATH/bin

      export MPD_HOST="localhost"
      export MPD_PORT="6969"
    '';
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

  programs.tmux = {
    enable = true;
    terminal = "tmux-256color";
    baseIndex = 0;
    prefix = "C-a";
    keyMode = "vi";
    extraConfig = ''
      set-option -sa terminal-features ",xterm*:RGB"

      set -g bell-action none
      set -g status-position top

      setw -g pane-base-index 0

      unbind C-b
      bind C-a send-prefix

      bind '`' select-window -t 0

      bind '"' split-window -c "#{pane_current_path}"
      bind % split-window -h -c "#{pane_current_path}"
      bind c new-window -c "#{pane_current_path}"

      set-option -g status-style bg=default
      set-window-option -g mode-keys vi

      set -g allow-passthrough on
      set -g set-titles on
      set -g set-titles-string "#{pane_current_command} - #{pane_current_path}"
    '';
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

  fonts.fontconfig = {
    enable = true;
    defaultFonts = {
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

  programs.alacritty = {
    enable = true;
    settings = {
      window = {
        dynamic_title = true;
        opacity = 0.90;
      };
      env = {
        WINIT_X11_SCALE_FACTOR = "1";
      };
      font = {
        size = 12.0;
        normal = {
          family = "Iosevka Nerd Font Mono";
          style = "Regular";
        };
        bold = {
          family = "Iosevka Nerd Font Mono";
          style = "Bold";
        };
        italic = {
          family = "Iosevka Nerd Font Mono";
          style = "Italic";
        };
        bold_italic = {
          family = "Iosevka Nerd Font Mono";
          style = "Bold Italic";
        };
      };
      colors = {
        primary = {
          foreground = "#f5f5f5";
          background = "#000000";
        };
        normal = {
          black = "#000000";
          red = "#ff4040";
          green = "#40ff40";
          yellow = "#ffff40";
          blue = "#4040ff";
          magenta = "#ff40ff";
          cyan = "#40ffff";
          white = "#f5f5f5";
        };
      };
      cursor = {
        style = {
          shape = "Block";
          blinking = "Always";
        };
        blink_interval = 250;
        blink_timeout = 0;
      };
    };
  };

  programs.rofi = {
    enable = true;
    theme = let
      selected = {
        highlight = mkLiteral "@adam-highlight-select";
        background-color = mkLiteral "@adam-bg-select";
        text-color = mkLiteral "@adam-fg-select";
      };
      normal = {
        highlight = mkLiteral "@adam-highlight";
        background-color = mkLiteral "@adam-bg";
        text-color = mkLiteral "@adam-fg";
      };
      alternate = {
        highlight = mkLiteral "@adam-highlight";
        background-color = mkLiteral "@adam-bg-alt";
        text-color = mkLiteral "@adam-fg";
      };
      selector = names: builtins.concatStringsSep ", " names;
    in {
      "*" = {
        font = "IosevkaNerdFont 12";
        background-color = mkLiteral "transparent";
        adam-bg = mkLiteral "#010007";
        adam-bg-alt = mkLiteral "#050311";
        adam-bg-select = mkLiteral "#363052";
        adam-fg = mkLiteral "#eee7f0";
        adam-fg-select = mkLiteral "#eee7f0";
        adam-border = mkLiteral "#fd72cd";
        adam-red = mkLiteral "#363052";
        adam-green = mkLiteral "#9990ca";
        adam-highlight = mkLiteral "#fa7bff";
        adam-highlight-select = mkLiteral "#fa7bff";
      };
      window = {
        background-color = mkLiteral "@adam-bg";
        border-color = mkLiteral "@adam-red";
        location = mkLiteral "center";
        border = mkLiteral "1px";
      };
      scrollbar = {
        handle-color = mkLiteral "@adam-red";
      };
      ${selector [ "inputbar" "prompt" "entry" "textbox" ]} = {
        text-color = mkLiteral "@adam-fg";
        background-color = mkLiteral "@adam-bg";
        border-colour = mkLiteral "@adam-bg";
      };
      textbox = {
        blink = true;
      };
      listview = {
        lines = 24;
        columns = 1;
        border-color = mkLiteral "@adam-green";
      };
      ${selector (map (n: "${n} selected.normal") [ "element-icon" "element" "element-text" ] ++ map (n: "${n} selected.urgent") [ "element-icon" "element" "element-text" ] ++ map (n: "${n} selected.active") [ "element-icon" "element" "element-text" ])} = selected;
      ${selector (map (n: "${n} normal.normal") [ "element-icon" "element" "element-text" ] ++ map (n: "${n} normal.urgent") [ "element-icon" "element" "element-text" ] ++ map (n: "${n} normal.active") [ "element-icon" "element" "element-text" ])} = normal;
      ${selector (map (n: "${n} alternate.normal") [ "element-icon" "element" "element-text" ] ++ map (n: "${n} alternate.urgent") [ "element-icon" "element" "element-text" ] ++ map (n: "${n} alternate.active") [ "element-icon" "element" "element-text" ])} = alternate;
    };
  };

  programs.btop = {
    enable = true;
    settings = {
      color_theme = "Default";
      theme_background = false;
      truecolor = true;
      force_tty = false;
      disable_presets = "Off";
      presets = "cpu:1:default,proc:0:default cpu:0:default,mem:0:default,net:0:default cpu:0:block,net:0:tty";
      vim_keys = true;
      disable_mouse = false;
      rounded_corners = true;
      terminal_sync = true;
      graph_symbol = "braille";
      graph_symbol_cpu = "default";
      graph_symbol_gpu = "default";
      graph_symbol_mem = "default";
      graph_symbol_net = "default";
      graph_symbol_proc = "default";
      shown_boxes = "cpu mem net proc";
      update_ms = 1000;
      proc_sorting = "pid";
      proc_reversed = false;
      proc_tree = false;
      proc_colors = true;
      proc_gradient = true;
      proc_per_core = false;
      proc_mem_bytes = true;
      proc_cpu_graphs = true;
      proc_info_smaps = false;
      proc_left = false;
      proc_filter_kernel = false;
      proc_follow_detailed = true;
      proc_aggregate = false;
      proc_tree_auto_collapse = 0;
      keep_dead_proc_usage = false;
      cpu_graph_upper = "Auto";
      cpu_graph_lower = "Auto";
      show_gpu_info = "Auto";
      cpu_invert_lower = true;
      cpu_single_graph = false;
      cpu_bottom = false;
      show_uptime = true;
      show_cpu_watts = true;
      check_temp = true;
      cpu_sensor = "Auto";
      show_coretemp = true;
      cpu_core_map = "";
      temp_scale = "celsius";
      base_10_sizes = false;
      show_cpu_freq = true;
      freq_mode = "first";
      clock_format = "%X";
      background_update = true;
      custom_cpu_name = "";
      disks_filter = "";
      mem_graphs = true;
      mem_below_net = false;
      zfs_arc_cached = true;
      show_swap = true;
      swap_disk = true;
      show_disks = true;
      only_physical = true;
      use_fstab = true;
      zfs_hide_datasets = false;
      disk_free_priv = false;
      show_io_stat = true;
      io_mode = false;
      io_graph_combined = false;
      io_graph_speeds = "";
      swap_upload_download = false;
      net_download = 100;
      net_upload = 100;
      net_auto = true;
      net_sync = true;
      net_iface = "";
      base_10_bitrate = "Auto";
      show_battery = true;
      selected_battery = "Auto";
      show_battery_watts = true;
      log_level = "WARNING";
      save_config_on_exit = true;
      nvml_measure_pcie_speeds = true;
      rsmi_measure_pcie_speeds = true;
      gpu_mirror_graph = true;
      shown_gpus = "nvidia amd intel apple";
      custom_gpu_name0 = "";
      custom_gpu_name1 = "";
      custom_gpu_name2 = "";
      custom_gpu_name3 = "";
      custom_gpu_name4 = "";
      custom_gpu_name5 = "";
    };
  };

  services.dunst = {
    enable = true;
    settings = {
      global = {
        font = "IosevkaNerdFontMono 10";
        width = "(300, 300)";
        height = "(0, 800)";
        offset = "(6, 34)";
        origin = "bottom-right";
        follow = "mouse";
        monitor = 1;
        padding = 12;
        horizontal_padding = 12;
        frame_width = 1;
        gap_size = 8;
        markup = "full";
        format = "<b>%s</b>\n%b";
        alignment = "left";
        vertical_alignment = "center";
      };
      urgency_low = {
        background = "#010007";
        foreground = "#eee7f0";
        frame_color = "#18132d";
        timeout = 10;
        default_icon = "dialog-information";
      };
      urgency_normal = {
        background = "#010007";
        foreground = "#eee7f0";
        frame_color = "#a871c1";
        timeout = 10;
        override_pause_level = 30;
        default_icon = "dialog-information";
      };
      urgency_critical = {
        background = "#010007";
        foreground = "#eee7f0";
        frame_color = "#f55b64";
        timeout = 0;
        override_pause_level = 60;
        default_icon = "dialog-warning";
      };
    };
  };

  services.hyprpaper = {
    enable = true;
    settings = {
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
