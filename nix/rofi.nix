{ config, ... }:

let
  inherit (config.lib.formats.rasi) mkLiteral;
in
{
  programs.rofi = {
    enable = true;
    theme = let
      selected = {
        highlight = mkLiteral "@adam-highlight-select";
        background-color = mkLiteral "@adam-bg-select";
        text-color = mkLiteral "@adam-fg-select";
      };
      normal = {
        highlight = mkLiteral "@adam-highlight";
        background-color = mkLiteral "@adam-bg";
        text-color = mkLiteral "@adam-fg";
      };
      alternate = {
        highlight = mkLiteral "@adam-highlight";
        background-color = mkLiteral "@adam-bg-alt";
        text-color = mkLiteral "@adam-fg";
      };
      selector = names: builtins.concatStringsSep ", " names;
    in {
      "@import" = "default";
      "*" = {
        font = "IosevkaNerdFont 12";
        background-color = mkLiteral "transparent";
        adam-bg = mkLiteral "#010007";
        adam-bg-alt = mkLiteral "#050311";
        adam-bg-select = mkLiteral "#363052";
        adam-fg = mkLiteral "#eee7f0";
        adam-fg-select = mkLiteral "#eee7f0";
        adam-border = mkLiteral "#fd72cd";
        adam-red = mkLiteral "#363052";
        adam-green = mkLiteral "#9990ca";
        adam-highlight = mkLiteral "#fa7bff";
        adam-highlight-select = mkLiteral "#fa7bff";
      };
      window = {
        background-color = mkLiteral "@adam-bg";
        border-color = mkLiteral "@adam-red";
        location = mkLiteral "center";
        border = mkLiteral "1px";
        border-radius = mkLiteral "12px";
      };
      scrollbar = {
        handle-color = mkLiteral "@adam-red";
      };
      ${selector [ "inputbar" "prompt" "entry" "textbox" ]} = {
        text-color = mkLiteral "@adam-fg";
        background-color = mkLiteral "@adam-bg";
        border-colour = mkLiteral "@adam-bg";
      };
      textbox = {
        blink = true;
      };
      listview = {
        lines = 24;
        columns = 1;
        border-color = mkLiteral "@adam-green";
      };
      ${selector (map (n: "${n} selected.normal") [ "element-icon" "element" "element-text" ] ++ map (n: "${n} selected.urgent") [ "element-icon" "element" "element-text" ] ++ map (n: "${n} selected.active") [ "element-icon" "element" "element-text" ])} = selected;
      ${selector (map (n: "${n} normal.normal") [ "element-icon" "element" "element-text" ] ++ map (n: "${n} normal.urgent") [ "element-icon" "element" "element-text" ] ++ map (n: "${n} normal.active") [ "element-icon" "element" "element-text" ])} = normal;
      ${selector (map (n: "${n} alternate.normal") [ "element-icon" "element" "element-text" ] ++ map (n: "${n} alternate.urgent") [ "element-icon" "element" "element-text" ] ++ map (n: "${n} alternate.active") [ "element-icon" "element" "element-text" ])} = alternate;
    };
  };
}
