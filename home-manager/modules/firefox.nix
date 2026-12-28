{ config, pkgs, ... }:

{
  stylix.targets.firefox.profileNames = [ "default" ];
  stylix.targets.firefox.enable = true;
  stylix.targets.firefox.colorTheme.enable = true;

  programs.firefox = {
    enable = true;
    configPath = ".mozilla/firefox";

    profiles.default = {
      id = 0;
      name = "default";
      isDefault = true;
      extensions.force = true;
    };
  };
}
