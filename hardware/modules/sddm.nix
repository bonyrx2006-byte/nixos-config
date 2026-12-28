{
  services = {
    displayManager = {
      defaultSession = "hyprland";
      sddm = {
        enable = true;
        wayland.enable = true;
      };
    };
  };

  programs.silentSDDM = {
    enable = true;
    theme = "rei";
  };
}
