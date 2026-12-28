{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    # Audio
    alsa-utils
    mpv

    # Clipboard & Tools
    cliphist
    wl-clipboard

    # Wallpapers
    waypaper
    awww

    # Hyprland & Wayland utils
    hyprshot
    hyprcursor
    hyprpolkitagent
    egl-wayland
    nemo

    home-manager
  ];

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    twemoji-color-font
    font-awesome
    powerline-fonts
    powerline-symbols
    nerd-fonts.hack
    dejavu_fonts
  ];
}
