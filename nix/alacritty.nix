{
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
}
