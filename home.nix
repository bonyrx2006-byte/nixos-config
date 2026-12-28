{ pkgs, ... }:
{
  home = {
    username = "bony";
    homeDirectory = "/home/bony";
    stateVersion = "25.05";
  };

  nixpkgs.config.allowUnfree = true;

  # убрать "Git tree is dirty"
  nix.package = pkgs.nix;
  nix.settings.warn-dirty = false;

  # убрать "443 unread news"
  news.display = "silent";

  imports = [
    ./home-manager/modules/default.nix
    ./home-manager/nixvim/nixvim.nix
  ];
}
