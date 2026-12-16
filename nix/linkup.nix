{ config, lib, pkgs, ... }:

let
  puter-config = "${config.home.homeDirectory}/puter/config";
  nix-jinx = pkgs.runCommand "emacs-jinx-site-lisp" {} ''
    mkdir -p $out
    ln -s ${pkgs.emacsPackages.jinx}/share/emacs/site-lisp/elpa/jinx-*/* $out/
  '';
in
{
  home.file = {
    ".gdbinit".source = config.lib.file.mkOutOfStoreSymlink "${puter-config}/gdb/.gdbinit";
    ".emacs.d/init.el".source = config.lib.file.mkOutOfStoreSymlink "${puter-config}/emacs/init.el";
    ".emacs.d/early-init.el".source = config.lib.file.mkOutOfStoreSymlink "${puter-config}/emacs/early-init.el";
    ".emacs.d/custom.el".source = config.lib.file.mkOutOfStoreSymlink "${puter-config}/emacs/custom.el";
    ".emacs.d/nix-jinx".source = nix-jinx;
    ".emacs.d/tree-sitter/libtree-sitter-qmljs.so".source =
      "${(pkgs.emacsPackages.treesit-grammars.with-grammars (g: [ g.tree-sitter-qmljs ]))}/lib/libtree-sitter-qmljs.so";
  } // lib.mapAttrs' (name: _: lib.nameValuePair ".emacs.d/lisp/${name}" {
    source = config.lib.file.mkOutOfStoreSymlink "${puter-config}/emacs/lisp/${name}";
  }) (builtins.readDir ../config/emacs/lisp);

  xdg.configFile."hypr/hyprland.lua".source =
    config.lib.file.mkOutOfStoreSymlink "${puter-config}/hypr/hyprland.lua";
}
