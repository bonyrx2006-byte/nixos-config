{ pkgs, inputs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./packages.nix
    ./wayland-packages.nix
    ./modules/amd.nix
    ./modules/games-disk.nix
    ./modules/user.nix
    ./modules/locales.nix
    ./modules/collect-garbage.nix
    ./modules/pipewire.nix
    ./modules/systemd.nix
    ./modules/sddm.nix
    ./modules/bootloader.nix
    ./modules/zram.nix
    ./modules/gamemode.nix
    ./modules/firejail.nix
    ./quattro.nix
    #happ
    inputs.happ-nixos.nixosModules.default
    inputs.zapret-rust.nixosModules.zapret-rust
  ];

  # Включаем HAPP с принудительным XWayland (чтобы не крашился в Hyprland)
  services.happ = {
    enable = true;
    forceXwayland = true; 
  };

  services.zapret-rust = {
    enable = true;
    interface = "any";
    strategy = "general.bat";
    backend = "nftables";
  };

  services.udev.extraRules = ''
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="2e3c", ATTRS{idProduct}=="c365", GROUP="input", MODE="0660"
    SUBSYSTEM=="usb", ATTR{idVendor}=="2e3c", ATTR{idProduct}=="c365", GROUP="input", MODE="0660"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="80a2", GROUP="input", MODE="0660"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0c45", ATTRS{idProduct}=="fefe", GROUP="input", MODE="0660"
  '';

  # Для виртуального геймпада (по желанию)
  hardware.uinput.enable = true;
  users.users.bony.extraGroups = [ "input" "uinput" ];


  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    consoleLogLevel = 0;
  };

  networking.firewall = {
    enable = true;
    allowPing = false;
  };

  services.flatpak.enable = true;
  virtualisation.docker.enable = true;

  environment.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
    NIXOS_OZONE_WL = "1";
    WLR_NO_HARDWARE_CURSORS = "1";
    EDITOR = "nvim";
  };

  networking = {
    hostName = "nixos"; # Define your hostname.
    networkmanager.enable = true; # enable networking
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  programs = {
    hyprland.xwayland.enable = true;
    hyprland.enable = true; # enable hyprland
    zsh.enable = true;
  };

  system.stateVersion = "24.11"; # Did you read the comment?
}
