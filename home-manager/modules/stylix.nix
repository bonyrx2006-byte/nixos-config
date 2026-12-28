{ pkgs, lib, config, ... }:
{
  home.pointerCursor.enable = true;
  dconf.enable = true;

  stylix = {
    enable = true;
    enableReleaseChecks = false;
    polarity = "dark"; # <-- добавьте эту строку
    # Обои те же, что в waypaper.
    image = ../wallpapers/others/uniunimikan-sea-girl.jpg;
    base16Scheme = "${pkgs.base16-schemes}/share/themes/black-metal.yaml";
    targets = {
      kitty.enable = true;
      btop.enable = true;
      yazi.enable = true;
      hyprland.enable = true;
      cava.enable = false;
      cava.rainbow.enable = false;
     
      hyprpaper.enable = lib.mkForce false;

      vesktop = {
        enable = true;
        colors.enable = true;
        fonts.enable = true;
      };
      fzf.enable = true;
      librewolf.enable = true;
      librewolf.profileNames = [ "gemakfy" ];
      firefox.enable = true;
      firefox.profileNames = [ "default" ];
      spicetify.enable = true;

      river.enable = false;
      zathura.enable = false;
      dunst.enable = false;
      waybar = {
       enable = true;
       addCss = false; # <-- Это критически важно!
      };
      rofi.enable = false;
    };

    icons = {
      enable = true;
      package = pkgs.tela-icon-theme;
      dark = "Papirus-Dark";
    };

    cursor = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Classic";
      size = 24;
    };

    fonts = {
      serif = {
        package = pkgs.dejavu_fonts;
        name = "DejaVu Serif";
      };

      sansSerif = {
        package = pkgs.dejavu_fonts;
        name = "DejaVu Sans";
      };

      monospace = {
        package = pkgs.nerd-fonts.hack;
        name = "Hack Nerd Font";
      };

      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
    };
  };

  xdg.configFile."vesktop/themes/stylix.theme.css".text =
    builtins.readFile config.xdg.configFile."Vencord/themes/stylix.theme.css".source;
}
