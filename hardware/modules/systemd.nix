{ pkgs, lib, ... }:
{
  #journald minimize logs
  services.journald = {
    settings.Journal = {
      SystemMaxUse = "50M";
      SystemMaxFiles = 5;
      RateLimitBurst = 500;
      RateLimitIntervalSec = "30s";
    };
  };

  # Mihomo (Clash Meta) TUN proxy daemon
  services.mihomo = {
    enable = false;
    tunMode = true;
    configFile = "/home/bony/decompile/mihomo/config.json";
    webui = pkgs.metacubexd;
  };

}
