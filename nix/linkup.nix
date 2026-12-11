{ config, lib, ... }:

let
  dotfiles = "${config.home.homeDirectory}/puter/dotfiles";
in
{
  home.file = {
    ".gdbinit".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/.gdbinit";
    ".emacs.d/init.el".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/.emacs.d/init.el";
    ".emacs.d/early-init.el".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/.emacs.d/early-init.el";
    ".emacs.d/custom.el".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/.emacs.d/custom.el";
  } // lib.mapAttrs' (name: _: lib.nameValuePair ".emacs.d/lisp/${name}" {
    source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/.emacs.d/lisp/${name}";
  }) (builtins.readDir ../dotfiles/.emacs.d/lisp);

  xdg.configFile."hypr/hyprland.lua".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/.config/hypr/hyprland.lua";
}
