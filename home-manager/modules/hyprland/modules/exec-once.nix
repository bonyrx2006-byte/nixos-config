{ lib, pkgs, ... }:
{
  wayland.windowManager.hyprland.settings.on = {
    _args = [
      "hyprland.start"
      (lib.generators.mkLuaInline ''
        function()
          hl.exec_cmd("waypaper --restore")
          hl.exec_cmd("waybar")
          hl.exec_cmd("${pkgs.hyprpolkitagent}/libexec/hyprpolkitagent")
          hl.exec_cmd("wl-paste --type text --watch cliphist store")
          hl.exec_cmd("wl-paste --type image --watch cliphist store")
          hl.exec_cmd("[workspace special:vpn silent] quattro-vpn")
          hl.exec_cmd("[workspace special:magic silent] firejail --caps.drop=all --nonewprivs --private-dev --private-tmp --ipc-namespace --noexec=/tmp --disable-mnt --dbus-user=filter --protocol=unix,inet,inet6 --blacklist=''${RUNUSER}/hypr --profile=spotify spotify")
        end
      '')
    ];
  };
}
