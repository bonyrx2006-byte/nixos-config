{ config, pkgs, inputs, ... }:
{
  services.xserver.videoDrivers = [ "amdgpu" ];
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  # Заменяем обычный Steam на Millennium из nixpkgs
  programs.steam = {
    enable = true;
    package = pkgs.steamWithMillennium;
  };
}
