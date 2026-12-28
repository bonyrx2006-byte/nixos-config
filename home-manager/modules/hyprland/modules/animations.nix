{
  wayland.windowManager.hyprland.settings = {
    config.animations.enabled = true;

    curve = [
      { _args = [ "easeOutExpo" { type = "bezier"; points = [ [ 0.16 1 ]   [ 0.3 1 ] ];   } ]; }
      { _args = [ "smoothOut"   { type = "bezier"; points = [ [ 0.25 1 ]   [ 0.5 1 ] ];   } ]; }
      { _args = [ "overshot"    { type = "bezier"; points = [ [ 0.05 0.9 ] [ 0.1 1.1 ] ]; } ]; }
      { _args = [ "linear"      { type = "bezier"; points = [ [ 0 0 ]      [ 1 1 ] ];     } ]; }
    ];

    animation = [
      # Окна
      { leaf = "windowsIn";   enabled = true; speed = 5; bezier = "overshot";    style = "popin 80%"; }
      { leaf = "windowsOut";  enabled = true; speed = 4; bezier = "smoothOut";   style = "popin 80%"; }
      { leaf = "windowsMove"; enabled = true; speed = 4; bezier = "easeOutExpo"; }

      # Layer-окна (rofi, панели, уведомления)
      { leaf = "layersIn";  enabled = true; speed = 4; bezier = "easeOutExpo"; style = "popin 80%"; }
      { leaf = "layersOut"; enabled = true; speed = 3; bezier = "smoothOut";   style = "popin 80%"; }

      # Прозрачность
      { leaf = "fadeIn";     enabled = true; speed = 4; bezier = "easeOutExpo"; }
      { leaf = "fadeOut";    enabled = true; speed = 3; bezier = "smoothOut"; }
      { leaf = "fadeDim";    enabled = true; speed = 5; bezier = "smoothOut"; }
      { leaf = "fadeLayers"; enabled = true; speed = 4; bezier = "smoothOut"; }

      # Рамки
      { leaf = "border";      enabled = true; speed = 8;  bezier = "easeOutExpo"; }
      { leaf = "borderangle"; enabled = true; speed = 40; bezier = "linear"; style = "loop"; }

      # Воркспейсы
      { leaf = "workspacesIn";      enabled = true; speed = 5; bezier = "easeOutExpo"; style = "slidefade 20%"; }
      { leaf = "workspacesOut";     enabled = true; speed = 5; bezier = "smoothOut";   style = "slidefade 20%"; }
      { leaf = "specialWorkspaceIn";  enabled = true; speed = 5; bezier = "easeOutExpo"; style = "slidefadevert 20%"; }
      { leaf = "specialWorkspaceOut"; enabled = true; speed = 5; bezier = "smoothOut";   style = "slidefadevert 20%"; }

      # Зум курсора
      { leaf = "zoomFactor"; enabled = true; speed = 5; bezier = "easeOutExpo"; }
    ];
  };
}
