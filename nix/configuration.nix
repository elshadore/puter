{ config, pkgs, ... }:

{ 
  imports = [
    <home-manager/nixos>
    ./firefox.nix
  ];

  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.users.adam = import ./home.nix;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "puter";

  networking.networkmanager.enable = true;

  time.timeZone = "Europe/London";

  i18n.defaultLocale = "en_GB.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_GB.UTF-8";
    LC_IDENTIFICATION = "en_GB.UTF-8";
    LC_MEASUREMENT = "en_GB.UTF-8";
    LC_MONETARY = "en_GB.UTF-8";
    LC_NAME = "en_GB.UTF-8";
    LC_NUMERIC = "en_GB.UTF-8";
    LC_PAPER = "en_GB.UTF-8";
    LC_TELEPHONE = "en_GB.UTF-8";
    LC_TIME = "en_GB.UTF-8";
  };

  console = {
    keyMap = "uk";
    font = "ter-v16n";
    packages = [ pkgs.terminus_font ];
  };

  services.printing.enable = true;

  services.tumbler.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  programs.zsh.enable = true;

  environment.pathsToLink = [ "/share/zsh" ];

  users.users."adam" = { isNormalUser = true; description = "adam"; shell = pkgs.zsh; extraGroups = [ "networkmanager" "wheel" ]; packages = with pkgs; [
      steam
      dunst
      wl-clipboard
      cliphist
      hyprland
      hyprpaper
      quickshell
      rofi
      kitty
      alacritty
      mpd
      mpc
      opencode
      krita
      gimp
      blender
      godot
      mpv
      kdePackages.okular
      ristretto
      nemo
      lxappearance
      tor-browser
      qbittorrent
      desmume
      bolt-launcher
      vbam
      prismlauncher
      love
    ];
  };

  fonts.packages = with pkgs; [
      nerd-fonts.iosevka
      nerd-fonts.jetbrains-mono
      noto-fonts-color-emoji
  ];

  programs.hyprland.enable = true;

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [ 
    git
    tmux
    vim
    emacs-pgtk
    wget
    curl
    stow
    cargo
    rustc
    rust-analyzer
    rustfmt
    zig
    zls
    (python315.overrideAttrs (old: {
      passthru = builtins.removeAttrs old.passthru [ "doc" ];
    }))
    python3Packages.python-lsp-server
    gcc
    gdb
    clang
    clang-tools
    lldb
    cmake
    gnumake
    libtool
    pkg-config
    btop
    htop-vim
    enchant
    enchant.dev
    hunspell
    hunspellDicts.en_GB-large
    scowl
    networkmanagerapplet
    lua-language-server
    sbcl
    cloc
    ffmpeg
    yt-dlp
    dtach
  ];

  networking.firewall.enable = true;

  system.stateVersion = "26.11";
}
