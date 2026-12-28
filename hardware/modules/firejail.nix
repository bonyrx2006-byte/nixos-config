{ pkgs, ... }:
let
  antigravity = pkgs.callPackage ../antigravity.nix { };
in
{
  programs.firejail = {
    enable = true;
    wrappedBinaries = {
      telegram-jail = {
        executable = "${pkgs.telegram-desktop}/bin/Telegram";
        profile = "${pkgs.firejail}/etc/firejail/telegram.profile";
        extraArgs = [
          "--caps.drop=all"
          "--nonewprivs"
          "--private-dev"
          "--private-tmp"
          "--ipc-namespace"
          "--noexec=/tmp"
          "--disable-mnt"
          "--dbus-user=filter"
          "--protocol=unix,inet,inet6"
          "--blacklist=\${RUNUSER}/hypr"
        ];
      };
      spotify-jail = {
        executable = "/home/bony/.nix-profile/bin/spotify";
        profile = "${pkgs.firejail}/etc/firejail/spotify.profile";
        extraArgs = [
          "--caps.drop=all"
          "--nonewprivs"
          "--private-dev"
          "--private-tmp"
          "--ipc-namespace"
          "--noexec=/tmp"
          "--disable-mnt"
          "--dbus-user=filter"
          "--protocol=unix,inet,inet6"
          "--blacklist=\${RUNUSER}/hypr"
        ];
      };
      lunarclient-jail = {
        executable = "${pkgs.lunar-client}/bin/lunarclient";
        profile = null;
        extraArgs = [
          "--noprofile"
          "--caps.drop=all"
          "--private-tmp"
          "--disable-mnt"
          "--ipc-namespace"
          "--protocol=unix,inet,inet6"
          "--nonewprivs"
          "--blacklist=\${RUNUSER}/hypr"

          "--dbus-user=filter"
          "--dbus-user.talk=com.feralinteractive.GameMode"
          "--dbus-user.talk=org.freedesktop.StatusNotifierWatcher"
          "--dbus-user.talk=org.kde.StatusNotifierWatcher"
          "--dbus-user.talk=org.freedesktop.Notifications"

          "--mkdir=~/.lunarclient"
          "--mkdir=~/.minecraft"
          "--mkdir=~/.config/Lunar Client"
          "--whitelist=~/.lunarclient"
          "--whitelist=~/.minecraft"
          "--whitelist=~/.config/Lunar Client"
        ];
      };
      vesktop-jail = {
        executable = "${pkgs.vesktop}/bin/vesktop";
        profile = null;
        extraArgs = [
          "--noprofile"
          "--caps.drop=all"
          "--private-tmp"
          "--disable-mnt"
          "--ipc-namespace"
          "--protocol=unix,inet,inet6"
          "--nonewprivs"
          "--noexec=/tmp"

          "--dbus-user=filter"
          "--dbus-user.talk=org.freedesktop.StatusNotifierWatcher"
          "--dbus-user.talk=org.kde.StatusNotifierWatcher"
          "--dbus-user.talk=org.freedesktop.Notifications"
          "--dbus-user.talk=org.freedesktop.portal.Desktop"
          "--dbus-user.talk=org.freedesktop.portal.ScreenCast"

          "--mkdir=~/.config/vesktop"
          "--whitelist=~/.config/vesktop"
        ];
      };
      obsidian-jail = {
        executable = "${pkgs.obsidian}/bin/obsidian";
        profile = "${pkgs.firejail}/etc/firejail/obsidian.profile";
        extraArgs = [
          "--env=ELECTRON_DISABLE_SANDBOX=1"

          "--net=none"
          "--nodbus"
          "--nosound"
          "--caps.drop=all"
          "--nonewprivs"
          "--seccomp"
          "--private-dev"
          "--private-tmp"
          "--ipc-namespace"
          "--noexec=/tmp"
          "--disable-mnt"
          "--blacklist=\${RUNUSER}/hypr"
        ];
      };
      antigravity-jail = {
        executable = "${antigravity}/bin/antigravity";
        profile = null;
        extraArgs = [
          "--noprofile"
          "--nonewprivs"
          "--nosound"
          "--private-tmp"
          "--disable-mnt"
          "--ipc-namespace"
          "--protocol=unix,inet,inet6"

          "--blacklist=\${RUNUSER}/hypr"

          "--noblacklist=/nix"
          "--read-only=/nix/store"
          "--noblacklist=/nix/var/nix/daemon-socket"
          "--noblacklist=/run/current-system"

          "--env=ELECTRON_DISABLE_SANDBOX=1"
          "--dbus-user=filter"
          "--dbus-user.talk=org.freedesktop.Notifications"
          "--dbus-user.talk=org.freedesktop.portal.Desktop"

          "--mkdir=~/.antigravity-ide"
          "--mkdir=~/.gemini"
          "--mkdir=~/.config/antigravity"
          "--mkdir=~/.config/Antigravity"
          "--mkdir=~/Documents/huina/mod_analyzer"

          "--whitelist=/home/bony/Documents/huina/mod_analyzer"
          "--whitelist=/home/bony/Documents/mft"
          "--whitelist=/home/bony/nix"
          "--whitelist=/home/bony/decompile"
          "--whitelist=/home/bony/Documents/ansible"
          "--whitelist=/home/bony/Documents/blog/"
          "--whitelist=/home/bony/.antigravity-ide"
          "--whitelist=/home/bony/.gemini"
          "--whitelist=/home/bony/.cache"
          "--whitelist=/home/bony/.local/share"
          "--whitelist=/home/bony/.config/antigravity"
          "--whitelist=/home/bony/.config/Antigravity"

          "--blacklist=/etc/nixos"
          "--blacklist=/home/bony/.ssh"
          "--blacklist=/home/bony/.gnupg"
          "--blacklist=/home/bony/.aws"
        ];
      };
    };
  };
}
