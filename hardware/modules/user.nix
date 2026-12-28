{ pkgs, ... }:
{
  users.users.bony = {
    isNormalUser = true;
    initialPassword = "changeme";
    description = "Bony";
    extraGroups = [
      "networkmanager"
      "wheel"
      "gamemode"
      "wireshark"
    ];
    packages = with pkgs; [ ];
    shell = pkgs.zsh;
  };

}
