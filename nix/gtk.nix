{ pkgs, ... }:

{
  gtk = {
    enable = true;

    theme = {
      name = "Mint-Y-Dark-Aqua";
      package = pkgs.mint-themes;
    };

    iconTheme = {
      name = "Mint-Y-Aqua";
      package = pkgs.mint-y-icons;
    };
  };
}
