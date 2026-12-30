{ lib, ... }:
let
  mkInline = lib.generators.mkLuaInline;
  mkBind = key: dsp: { _args = [ (mkInline key) (mkInline dsp) ]; };
  mkBindOpt = key: dsp: opt: { _args = [ (mkInline key) (mkInline dsp) opt ]; };
in
{
  wayland.windowManager.hyprland.settings = {
    mainMod._var = "SUPER";
    terminal._var = "kitty --single-instance";
    menu._var = "rofi -show drun";
    fileManager._var = "nemo";

    bind = [
      # Window/Session actions
      (mkBind ''mainMod .. " + Q"'' "hl.dsp.exec_cmd(terminal)")
      (mkBind ''mainMod .. " + C"'' "hl.dsp.window.close()")
      (mkBind ''mainMod .. " + M"'' "hl.dsp.exit()")
      (mkBind ''mainMod .. " + E"'' "hl.dsp.exec_cmd(fileManager)")
      (mkBind ''mainMod .. " + V"'' ''hl.dsp.window.float({ action = "toggle" })'')
      (mkBind ''mainMod .. " + R"'' "hl.dsp.exec_cmd(menu)")
      (mkBind ''mainMod .. " + SHIFT + R"'' ''hl.dsp.exec_cmd("rofi -modi emoji -show emoji")'')
      (mkBind ''mainMod .. " + Tab"'' ''hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy")'')
      (mkBind ''mainMod .. " + X"'' ''hl.dsp.exec_cmd("firefox")'')
      (mkBind ''mainMod .. " + B"'' ''hl.dsp.exec_cmd("spotify-jail")'')
      (mkBind ''mainMod .. " + T"'' ''hl.dsp.exec_cmd("vesktop-jail")'')
      (mkBind ''mainMod .. " + G"'' ''hl.dsp.exec_cmd("lunarclient-jail")'')
      (mkBind ''mainMod .. " + O"'' ''hl.dsp.exec_cmd("record-toggle")'')
      (mkBind ''mainMod .. " + D"'' ''hl.dsp.exec_cmd("telegram-jail")'')
      (mkBind ''mainMod .. " + P"'' "hl.dsp.window.pseudo()")
      (mkBind ''mainMod .. " + F"'' "hl.dsp.window.fullscreen()")
      (mkBind ''"Print"'' ''hl.dsp.exec_cmd("hyprshot -m region --freeze -o ~/screenshots/")'')

      # Move focus with mainMod + arrow keys (hjkl)
      (mkBind ''mainMod .. " + H"'' ''hl.dsp.focus({ direction = "left" })'')
      (mkBind ''mainMod .. " + L"'' ''hl.dsp.focus({ direction = "right" })'')
      (mkBind ''mainMod .. " + K"'' ''hl.dsp.focus({ direction = "up" })'')
      (mkBind ''mainMod .. " + J"'' ''hl.dsp.focus({ direction = "down" })'')

      # Special workspace (scratchpad)
      (mkBind ''mainMod .. " + S"'' ''hl.dsp.workspace.toggle_special("magic")'')
      (mkBind ''mainMod .. " + SHIFT + S"'' ''hl.dsp.window.move({ workspace = "special:magic" })'')

      # Пространство для VPN
      (mkBind ''mainMod .. " + W"'' ''hl.dsp.workspace.toggle_special("vpn")'')
      (mkBind ''mainMod .. " + SHIFT + W"'' ''hl.dsp.window.move({ workspace = "special:vpn" })'')

      # Игровое пространство
      (mkBind ''mainMod .. " + A"'' ''hl.dsp.focus({ workspace = "name:games" })'')
      (mkBind ''mainMod .. " + SHIFT + A"'' ''hl.dsp.window.move({ workspace = "name:games" })'')

      # Workspace scroll
      (mkBind ''mainMod .. " + mouse_down"'' ''hl.dsp.focus({ workspace = "e+1" })'')
      (mkBind ''mainMod .. " + mouse_up"'' ''hl.dsp.focus({ workspace = "e-1" })'')

      # Mouse dragging / resizing
      (mkBindOpt ''mainMod .. " + mouse:272"'' "hl.dsp.window.drag()" { mouse = true; })
      (mkBindOpt ''mainMod .. " + mouse:273"'' "hl.dsp.window.resize()" { mouse = true; })

      # Active window resizing
      (mkBindOpt ''mainMod .. " + SHIFT + L"'' ''hl.dsp.window.resize({ x = 50, y = 0, relative = true })'' { repeating = true; })
      (mkBindOpt ''mainMod .. " + SHIFT + H"'' ''hl.dsp.window.resize({ x = -50, y = 0, relative = true })'' { repeating = true; })
      (mkBindOpt ''mainMod .. " + SHIFT + K"'' ''hl.dsp.window.resize({ x = 0, y = -50, relative = true })'' { repeating = true; })
      (mkBindOpt ''mainMod .. " + SHIFT + J"'' ''hl.dsp.window.resize({ x = 0, y = 50, relative = true })'' { repeating = true; })

      # Audio & brightness keys
      (mkBindOpt ''"XF86AudioRaiseVolume"'' ''hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+")'' { locked = true; repeating = true; })
      (mkBindOpt ''"XF86AudioLowerVolume"'' ''hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")'' { locked = true; repeating = true; })
      (mkBindOpt ''"XF86AudioMute"'' ''hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")'' { locked = true; repeating = true; })
      (mkBindOpt ''"XF86AudioMicMute"'' ''hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")'' { locked = true; repeating = true; })
      (mkBindOpt ''"XF86MonBrightnessUp"'' ''hl.dsp.exec_cmd("brightnessctl s 10%+")'' { locked = true; repeating = true; })
      (mkBindOpt ''"XF86MonBrightnessDown"'' ''hl.dsp.exec_cmd("brightnessctl s 10%-")'' { locked = true; repeating = true; })

      # Media controls
      (mkBindOpt ''"XF86AudioNext"'' ''hl.dsp.exec_cmd("playerctl next")'' { locked = true; })
      (mkBindOpt ''"XF86AudioPause"'' ''hl.dsp.exec_cmd("playerctl play-pause")'' { locked = true; })
      (mkBindOpt ''"XF86AudioPlay"'' ''hl.dsp.exec_cmd("playerctl play-pause")'' { locked = true; })
      (mkBindOpt ''"XF86AudioPrev"'' ''hl.dsp.exec_cmd("playerctl previous")'' { locked = true; })
    ]
    ++ (builtins.concatMap (i:
      let key = toString (lib.trivial.mod i 10); in
      [
        (mkBind ''mainMod .. " + ${key}"'' ''hl.dsp.focus({ workspace = ${toString i} })'')
        (mkBind ''mainMod .. " + SHIFT + ${key}"'' ''hl.dsp.window.move({ workspace = ${toString i} })'')
      ]
    ) (lib.range 1 10));
  };
}
