{ config, ... }:

{
  programs.zsh = {
    enable = true;
    defaultKeymap = "emacs";
    enableCompletion = true;

    shellAliases = {
      cls = "tput reset";
      ls = "ls --color=auto";
      ll = "ls -lah";
      grep = "grep --color=auto";
      tmux = "tmux -2";
    };

    sessionVariables = {
      _JAVA_AWT_WM_NONREPARENTING = 1;
      LSP_USE_PLISTS = true;
      EDITOR = "emacsclient -c -a emacs";
      VISUAL = "emacsclient -c -a emacs";
      TERMINAL = "alacritty";
      BROWSER = "firefox";
      DOTNET_CLI_TELEMETRY_OPTOUT = 1;
      LESSHISTFILE = ".history";
      GOPATH = "${config.home.homeDirectory}/go";
      MPD_HOST = "localhost";
      MPD_PORT = 6969;
    };

    history = {
      size = 10000;
      save = 10000;
      extended = true;
      share = true;
      ignoreDups = true;
    };

    setOptions = [
      "NO_BEEP"
    ];

    syntaxHighlighting.enable = true;
    autosuggestion.enable = true;
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      add_newline = false;
      format = "[λ](cyan):$directory$git_branch$git_status\n$character";
      character = {
        success_symbol = "[>](bold)";
        error_symbol = "[>](bold)";
      };
      directory = {
        style = "blue";
        format = "[$path]($style)";
      };
      git_branch = {
        style = "green";
        format = "[@$branch]($style)";
      };
      git_status = {
        style = "green";
        format = "[$modified$untracked]($style)";
        modified = "*";
        untracked = "?";
      };
    };
  };

  home.sessionPath = [
    "$HOME/bin"
    "$HOME/.local/bin"
    "$HOME/puter/scriptz"
    "$HOME/.cargo/bin"
    "/usr/local/go/bin"
    "$HOME/go/bin"
  ];
}
