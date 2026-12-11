{ pkgs, ... }:

let
  miku-cursor = pkgs.stdenvNoCC.mkDerivation {
    pname = "miku-cursor";
    version = "unstable-2024-06-05";

    src = pkgs.fetchFromGitHub {
      owner = "supermariofps";
      repo = "hatsune-miku-windows-linux-cursors";
      rev = "471ff88156e9a3dc8542d23e8cae4e1c9de6e732";
      hash = "sha256-HCHo4GwWLvjjnKWNiHb156Z+NQqliqLX1T1qNxMEMfE=";
    };

    dontBuild = true;

    installPhase = ''
      runHook preInstall
      mkdir -p $out/share/icons/miku-cursor-linux
      cp -r miku-cursor-linux/* $out/share/icons/miku-cursor-linux/
      runHook postInstall
    '';
  };
in
{
  home.pointerCursor = {
    enable = true;
    name = "miku-cursor-linux";
    package = miku-cursor;
    size = 32;
    gtk.enable = true;
    x11.enable = true;
  };
}
