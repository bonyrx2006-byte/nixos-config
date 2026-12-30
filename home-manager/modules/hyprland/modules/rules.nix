{
  wayland.windowManager.hyprland.settings = {
    window_rule = [
      {
        name = "no-gaps-wtv1";
        match = {
          workspace = "w[tv1]";
          float = false;
        };
        border_size = 0;
      }
      {
        name = "no-gaps-f1";
        match = {
          workspace = "f[1]";
          float = false;
        };
        border_size = 0;
      }
      {
        name = "spotify-special";
        match.class = "spotify";
        workspace = "special:magic silent";
      }
      {
        name = "v2rayn-special";
        match.class = "v2rayN";
        workspace = "special:magic silent";
      }
      {
        name = "quattro-special";
        match.class = "(?i).*quattro.*";
        workspace = "special:vpn silent";
      }
      {
        name = "steam-games-workspace";
        match.class = "steam";
        workspace = "name:games silent";
      }
      {
        # всё, кроме главного окна Steam, делаем плавающим
        name = "steam-popups-float";
        match = {
          class = "steam";
          title = "negative:^Steam$";
        };
        float = true;
      }
      {
        name = "games-fullscreen";
        match.class = "(steam_app_.*|gamescope)";
        workspace = "name:games";
        fullscreen = true;
      }
      {
        name = "suppress-maximize";
        match.class = ".*";
        suppress_event = "maximize";
      }
        {
	 name = "kitty-opacity";
	 match.class = "kitty";
	 opacity = "0.75 override 0.75 override";
	}
	{
	 name = "spotify-opacity";
	 match.class = "spotify";
	 opacity = "0.75 override 0.75 override";
	}
    ];

    layer_rule = [
      {
        name = "rofi-popin";
        match.namespace = "rofi";
        animation = "popin 80%";
      }
      {
        name = "rofi-blur";
        match.namespace = "rofi";
        blur = true;
      }
      {
        name = "rofi-ignore-alpha";
        match.namespace = "rofi";
        ignore_alpha = 0.5;
      }
      {
        name = "tools-no-anim";
        match.namespace = "(selection|hyprpicker|slurp)";
        no_anim = true;
      }
    ];
  };
}
