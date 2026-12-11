{ config, lib, ... }:

let
  config = "${config.home.homeDirectory}/puter/config";
in
{
  home.file = {
    ".gdbinit".source = config.lib.file.mkOutOfStoreSymlink "${config}/gdb/.gdbinit";
    ".emacs.d/init.el".source = config.lib.file.mkOutOfStoreSymlink "${config}/emacs/init.el";
    ".emacs.d/early-init.el".source = config.lib.file.mkOutOfStoreSymlink "${config}/emacs/early-init.el";
    ".emacs.d/custom.el".source = config.lib.file.mkOutOfStoreSymlink "${config}/emacs/custom.el";
  } // lib.mapAttrs' (name: _: lib.nameValuePair ".emacs.d/lisp/${name}" {
    source = config.lib.file.mkOutOfStoreSymlink "${config}/emacs/lisp/${name}";
  }) (builtins.readDir ../config/.emacs.d/lisp);

  xdg.configFile."hypr/hyprland.lua".source =
    config.lib.file.mkOutOfStoreSymlink "${config}/hypr/hyprland.lua";
}
