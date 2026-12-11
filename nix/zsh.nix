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

    initContent = ''
      git_prompt_status() {
        local branch
        branch=$(git symbolic-ref --short HEAD 2>/dev/null)
        if [[ -z "$branch" ]]; then
          return
        fi

        local status=""
        if ! git diff --quiet 2>/dev/null; then
          status="''${status}*"
        fi
        if [[ -n "$(git ls-files --others --exclude-standard 2>/dev/null)" ]]; then
          status="''${status}?"
        fi

        echo "$branch''${status}"
      }

      prompt_status() {
        local gitout=$(git_prompt_status)

        if [[ -z "$gitout" ]]; then
          PROMPT="%F{cyan}λ%f:%F{blue}%~%f
      > "
        else
          PROMPT="%F{cyan}λ%f:%F{blue}%~%f@%F{green}''${gitout}%f
      > "
        fi
      }

      autoload -Uz add-zsh-hook
      add-zsh-hook precmd prompt_status
      prompt_status
    '';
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
