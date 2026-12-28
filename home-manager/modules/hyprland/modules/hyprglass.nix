{ pkgs, ... }:
let
  hyprglass = pkgs.hyprlandPlugins.mkHyprlandPlugin {
    pluginName = "hyprglass";
    version = "1.3.0";
    src = pkgs.fetchFromGitHub {
      owner = "hyprnux";
      repo = "hyprglass";
      rev = "11c0dd6a3f8ce7ecfb22471a67931244b24ce367";
      hash = "sha256-io8Tm/A4i+tY7ayospLF2LNRbu+k1BP/E/YE76xaXEs=";
    };
    nativeBuildInputs = [ pkgs.wayland-scanner ];
    buildInputs = [ pkgs.wayland pkgs.wayland-protocols ];
    installPhase = ''
      runHook preInstall
      mkdir -p $out/lib
      cp hyprglass.so $out/lib/libhyprglass.so
      runHook postInstall
    '';
    meta = {
      description = "Liquid Glass effects for Hyprland";
      homepage = "https://github.com/hyprnux/hyprglass";
    };
  };
in
{
  wayland.windowManager.hyprland.plugins = [ hyprglass ];

  wayland.windowManager.hyprland.extraConfig = ''
    if hl.plugin.hyprglass then
      local hg = hl.plugin.hyprglass

      hg.config({
        default_theme = "dark",
        default_preset = "pomme",
        layers = { enabled = true },
      })

      -- стекло на waybar
-- hg.layer("waybar", { preset = "subtle", mask_mode = "contour", mask_threshold = 0.05 })

      -- отключить стекло для видео и полноэкранных окон
      hl.window_rule({ match = { class = "mpv" }, tag = "+hyprglass_disabled" })
      hl.window_rule({ match = { fullscreen = true }, tag = "+hyprglass_disabled" })
    end
  '';
}
