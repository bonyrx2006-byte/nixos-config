{ config, ... }:
{
  programs.cava = {
    enable = true;

    settings.color = {
      gradient = 0;
      foreground = "'#${config.lib.stylix.colors.base0A}'";
    };
  };
}
