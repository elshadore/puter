{ pkgs, ... }:

{
  gtk = {
    enable = true;

    font = {
      name = "IosevkaNerdFontMono";
      size = 11;
    };

    theme = {
      name = "Mint-Y-Dark-Blue";
      package = pkgs.mint-themes;
    };

    iconTheme = {
      name = "Mint-Y-Sand";
      package = pkgs.mint-y-icons;
    };
  };
}
