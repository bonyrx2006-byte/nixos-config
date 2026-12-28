{ config, pkgs, lib, ... }:
let
  inherit (config.lib.formats.rasi) mkLiteral;
  colors = config.lib.stylix.colors;

  # Непрозрачность фона, в процентах (на waybar 55)
  pillOpacity = 80;
  pillAlpha = lib.fixedWidthString 2 "0"
    (lib.toHexString (builtins.floor (pillOpacity * 255 / 100.0)));
in
{
  programs.rofi = {
    enable = true;
    plugins = [ pkgs.rofi-emoji ];

    theme = {
      configuration = {
        modi = "drun,window,run";
        show-icons = false;
        drun-display-format = "{name}";
      };

      "*" = {
        font = "Hack Nerd Font 15px";
        background-color = mkLiteral "transparent";
        text-color = mkLiteral "#${colors.base05}";
      };

      # По центру экрана, единый фон
      window = {
        location = mkLiteral "center";
        anchor = mkLiteral "center";
        width = mkLiteral "320px";
        padding = mkLiteral "0px";
        border = mkLiteral "0px";
        border-radius = mkLiteral "13px";
        background-color = mkLiteral "#${colors.base01}${pillAlpha}";
      };

      mainbox = {
        children = mkLiteral "[inputbar, listview]";
        spacing = mkLiteral "6px";
        padding = mkLiteral "8px";
        border = mkLiteral "0px";
      };

      inputbar = {
        children = mkLiteral "[entry]";
        padding = mkLiteral "6px 12px 10px";
        border = mkLiteral "0px 0px 1px 0px";
        border-color = mkLiteral "#${colors.base03}";
      };

      entry = {
        placeholder = "Поиск…";
        placeholder-color = mkLiteral "#${colors.base04}";
        cursor-color = mkLiteral "#${colors.base0A}";
      };

      listview = {
        columns = 1;
        lines = 7;
        spacing = mkLiteral "0px";
        scrollbar = false;
        fixed-height = false;
        padding = mkLiteral "0px";
        border = mkLiteral "0px";
      };

      element = {
        padding = mkLiteral "6px 12px";
        border = mkLiteral "0px";
        border-radius = mkLiteral "8px";
      };

      "element normal.normal, element alternate.normal" = {
        background-color = mkLiteral "transparent";
        text-color = mkLiteral "#${colors.base05}";
      };

      "element selected.normal" = {
        background-color = mkLiteral "#${colors.base02}";
        text-color = mkLiteral "#${colors.base0A}";
      };

      element-text = {
        background-color = mkLiteral "transparent";
        text-color = mkLiteral "inherit";
      };
    };
  };
}
