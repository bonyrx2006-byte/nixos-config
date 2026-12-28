{
  pkgs,
  inputs,
  ...
}:
let
 spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  programs.spicetify = {
    enable = true;
    wayland = true;

    enabledExtensions = with spicePkgs.extensions; [
      adblock
      historyShortcut
      shuffle
      fullAppDisplay
    ];
  };
}
