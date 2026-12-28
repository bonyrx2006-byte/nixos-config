{ pkgs, lib, ... }:
let
  quattro = pkgs.stdenv.mkDerivation {
    pname = "quattro-vpn";
    version = "0.35.9";

    src = pkgs.fetchurl {
      url = "https://github.com/QuattroApps/QuattroApp/releases/download/v0.35.9/quattro-vpn-0.35.9-linux-x86_64.tar.gz";
      sha256 = "99276c8f27eab1bedd01ed74c763bb00c6e01f8ab69847d0dadf6267aea226b0";
    };

    nativeBuildInputs = with pkgs; [ autoPatchelfHook makeWrapper ];
    buildInputs = with pkgs; [ gtk3 glib libsecret libepoxy stdenv.cc.cc.lib ];

    dontStrip = true;
    dontBuild = true;
    dontWrapGApps = true;

    installPhase = ''
      runHook preInstall
      mkdir -p $out/bin $out/share
      cp -a opt usr $out/

      mv $out/usr/share/applications $out/usr/share/icons $out/share/
      mkdir -p $out/share/polkit-1
      mv $out/usr/share/polkit-1/actions $out/share/polkit-1/

      substituteInPlace $out/share/applications/quattro-vpn.desktop \
        --replace-fail "/opt/quattro-vpn/quattro_vpn" "$out/bin/quattro-vpn"
      substituteInPlace $out/share/polkit-1/actions/ru.quattrocloud.vpnapp.policy \
        --replace-fail "/usr/lib/quattro-vpn/quattro-tunnel" "$out/usr/lib/quattro-vpn/quattro-tunnel"

      # Обёртка запускает GUI именно из /opt/quattro-vpn,
      # потому что демон проверяет путь вызывающего процесса.
      mkdir -p $out/bin
      cat > $out/bin/quattro-vpn <<EOF
      #!/bin/sh
      export LD_LIBRARY_PATH=/opt/quattro-vpn/lib:${lib.makeLibraryPath [ pkgs.libGL ]}:\$LD_LIBRARY_PATH
      export PATH=${lib.makeBinPath [ pkgs.xdg-utils ]}:\$PATH
      exec /opt/quattro-vpn/quattro_vpn "\$@"
      EOF
      chmod +x $out/bin/quattro-vpn
      runHook postInstall
    '';

    meta = {
      description = "Quattro VPN (Xray-based client)";
      homepage = "https://quattro-info.ru";
      license = lib.licenses.unfree;
      platforms = [ "x86_64-linux" ];
    };
  };
in
{
  environment.systemPackages = [ quattro ];
  security.polkit.enable = true;

  # /opt/quattro-vpn должен быть НАСТОЯЩЕЙ копией (не симлинком) и принадлежать root:
  # демон проверяет путь программы, а обычный пользователь не должен мочь её подменить.
  system.activationScripts.quattro-opt = ''
    rm -rf /opt/quattro-vpn
    mkdir -p /opt
    cp -a ${quattro}/opt/quattro-vpn /opt/quattro-vpn
    chown -R root:root /opt/quattro-vpn
  '';

  systemd.tmpfiles.rules = [
    "d /usr/lib 0755 root root -"
    "d /usr/share 0755 root root -"
    "L+ /usr/lib/quattro-vpn - - - - ${quattro}/usr/lib/quattro-vpn"
    "L+ /usr/share/quattro-vpn - - - - ${quattro}/usr/share/quattro-vpn"
  ];

  systemd.services.quattro-vpn = {
    description = "Quattro VPN Tunnel Daemon";
    after = [ "network-online.target" "systemd-resolved.service" ];
    wants = [ "network-online.target" ];
    wantedBy = [ "multi-user.target" ];
    restartTriggers = [ quattro ];
    path = with pkgs; [ iproute2 nftables iptables coreutils ];
    environment.XRAY_LOCATION_ASSET = "${quattro}/usr/share/quattro-vpn";
    serviceConfig = {
      Type = "simple";
      ExecStart = "${quattro}/usr/lib/quattro-vpn/quattro-tunnel run";
      ExecStopPost = "-${quattro}/usr/lib/quattro-vpn/quattro-tunnel cleanup";
      Restart = "on-failure";
      RestartSec = 2;
      RuntimeDirectory = "quattro-vpn";
      RuntimeDirectoryMode = "0755";
      LogsDirectory = "quattro-vpn";
      LogsDirectoryMode = "0750";
      LimitNOFILE = 1048576;
    };
  };
}
