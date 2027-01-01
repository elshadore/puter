{ config, lib, pkgs, ... }:

let
  puter-config = "${config.home.homeDirectory}/puter/config";
in
{
  home.file = {
    ".gdbinit".source = config.lib.file.mkOutOfStoreSymlink "${puter-config}/gdb/.gdbinit";
    ".sbclrc".source = config.lib.file.mkOutOfStoreSymlink "${puter-config}/sbcl/.sbclrc";
    ".emacs.d/init.el".source = config.lib.file.mkOutOfStoreSymlink "${puter-config}/emacs/init.el";
    ".emacs.d/early-init.el".source = config.lib.file.mkOutOfStoreSymlink "${puter-config}/emacs/early-init.el";
    ".emacs.d/custom.el".source = config.lib.file.mkOutOfStoreSymlink "${puter-config}/emacs/custom.el";
    ".emacs.d/lisp".source = config.lib.file.mkOutOfStoreSymlink "${puter-config}/emacs/lisp";
    ".emacs.d/tree-sitter/libtree-sitter-qmljs.so".source =
      "${(pkgs.emacsPackages.treesit-grammars.with-grammars (g: [ g.tree-sitter-qmljs ]))}/lib/libtree-sitter-qmljs.so";
  };

  xdg.configFile = {
    "hypr".source =
      config.lib.file.mkOutOfStoreSymlink "${puter-config}/hypr";
    "quickshell".source =
      config.lib.file.mkOutOfStoreSymlink "${puter-config}/quickshell";
    "dunst".source =
      config.lib.file.mkOutOfStoreSymlink "${puter-config}/dunst";
    "rofi".source =
      config.lib.file.mkOutOfStoreSymlink "${puter-config}/rofi";
  };
}
