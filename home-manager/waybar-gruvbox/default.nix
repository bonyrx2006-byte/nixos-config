{ pkgs, config, ... }:
let
  # Иконка Nerd Font по коду, чтобы не терялась при копировании
  icon = code: builtins.fromJSON ''"\u${code}"'';

  colors = config.lib.stylix.colors;

  # Дни недели для выдвижной части часов, сегодняшний выделен
  weekDays = pkgs.writeShellScript "week-days" ''
    today=$(${pkgs.coreutils}/bin/date +%u)
    names=(Пн Вт Ср Чт Пт Сб Вс)
    text=""

    for i in 1 2 3 4 5 6 7; do
      name=" ''${names[$((i - 1))]} "
      if [ "$i" = "$today" ]; then
        name="<span background='#${colors.base0A}' color='#${colors.base00}'><b>$name</b></span>"
      fi
      text+="$name"
    done

    printf '{"text":"%s"}\n' "$text"
  '';

  # Значок для трея: тот же шрифт и цвет, что в микшере
  trayIcon = code: pkgs.runCommand "tray-${code}.png" { } ''
    ${pkgs.imagemagick}/bin/magick -background none -fill '#${colors.base05}' \
      -font ${pkgs.nerd-fonts.hack}/share/fonts/truetype/NerdFonts/Hack/HackNerdFont-Regular.ttf \
      -pointsize 96 -size 128x128 -gravity center label:'${icon code}' PNG32:$out
  '';

  # Микшер: одна кнопка на каждое приложение, которое играет звук
  appVolume = pkgs.writeShellScript "app-volume" ''
    export LC_ALL=C.UTF-8
    pactl=${pkgs.pulseaudio}/bin/pactl
    jq=${pkgs.jq}/bin/jq

    app=$($pactl -f json list sink-inputs | $jq -c --argjson n "$1" '
      .[$n] // empty | {
        id: .index,
        mute: .mute,
        name: (.properties["application.name"] // "?"),
        bin: (.properties["application.process.binary"] // ""),
        vol: ([.volume[].value_percent | rtrimstr("%") | tonumber] | max)
      }')
    [ -z "$app" ] && exit 0

    id=$(echo "$app" | $jq .id)
    vol=$(echo "$app" | $jq .vol)

    case "$2" in
      up) new=$((vol + 10)); [ $new -gt 100 ] && new=100
          $pactl set-sink-input-volume "$id" "$new%" ;;
      down) $pactl set-sink-input-volume "$id" -10% ;;
      mute) $pactl set-sink-input-mute "$id" toggle ;;
      *) echo "$app" | $jq -c '
         ("\(.name) \(.bin)" | ascii_downcase) as $a
         | (if   ($a | test("firefox|librewolf")) then "\uf269"
            elif ($a | test("spotify"))           then "\uf1bc"
            elif ($a | test("discord|vesktop"))   then "\uf1ff"
            elif ($a | test("telegram"))          then "\uf2c6"
            elif ($a | test("chrom"))             then "\uf268"
            elif ($a | test("mpv|vlc"))           then "\uf04b"
            else "\uf001" end) as $icon
         | (25 + ([.vol, 100] | min) * 0.75 | round) as $alpha
         | {
           text: "<span alpha=\"\($alpha)%\">\($icon)</span>",
           tooltip: "\(.name | @html): \(.vol)%\nКолесо: громкость, клик: без звука",
           class: (if .mute then "muted" else "on" end)
         }'
         exit 0 ;;
    esac
    pkill -RTMIN+8 waybar
  '';

  appSlot = n: {
    exec = "${appVolume} ${toString n} status";
    return-type = "json";
    interval = 2;
    signal = 8;
    on-click = "${appVolume} ${toString n} mute";
    on-scroll-up = "${appVolume} ${toString n} up";
    on-scroll-down = "${appVolume} ${toString n} down";
  };
in
{
  programs.waybar = {
    enable = true;
    package = pkgs.waybar.overrideAttrs (old: {
      postPatch = (old.postPatch or "") + ''
        substituteInPlace src/modules/hyprland/workspace.cpp \
          --replace-warn 'm_ipc.getSocket1Reply("dispatch focusworkspaceoncurrentmonitor " + std::to_string(id()));' 'm_ipc.getSocket1Reply("dispatch hl.dsp.focus({ workspace = " + std::to_string(id()) + " })");' \
          --replace-warn 'm_ipc.getSocket1Reply("dispatch workspace " + std::to_string(id()));' 'm_ipc.getSocket1Reply("dispatch hl.dsp.focus({ workspace = " + std::to_string(id()) + " })");' \
          --replace-warn 'm_ipc.getSocket1Reply("dispatch focusworkspaceoncurrentmonitor name:" + name());' 'm_ipc.getSocket1Reply("dispatch hl.dsp.focus({ workspace = \"" + name() + "\" })");' \
          --replace-warn 'm_ipc.getSocket1Reply("dispatch workspace name:" + name());' 'm_ipc.getSocket1Reply("dispatch hl.dsp.focus({ workspace = \"" + name() + "\" })");' \
          --replace-warn 'm_ipc.getSocket1Reply("dispatch togglespecialworkspace " + name());' 'm_ipc.getSocket1Reply("dispatch hl.dsp.workspace.toggle_special(\"" + name() + "\")");' \
          --replace-warn 'm_ipc.getSocket1Reply("dispatch togglespecialworkspace");' 'm_ipc.getSocket1Reply("dispatch hl.dsp.workspace.toggle_special()");'
      '';
    });

    style = builtins.readFile ./style.css;

    settings = [
      {
        layer = "top";
        margin-left = 13;
        margin-right = 13;
        spacing = 0;

        modules-left = [ "group/power" "hyprland/workspaces" "tray" ];
        modules-center = [ "custom/lyrics" ];
        modules-right = [
          # "custom/wallpaper"  # кнопка обоев временно отключена
          "wlr/taskbar"
          "group/mixer"
          "pulseaudio/slider"
          "hyprland/language"
          "group/date"
        ];

        # При наведении на значок NIX выезжают кнопки питания
        "group/power" = {
          orientation = "inherit";
          drawer = {
            transition-duration = 300;
            transition-left-to-right = true;
          };
          modules = [ "custom/appmenuicon" "custom/suspend" "custom/reboot" "custom/poweroff" ];
        };

        "custom/appmenuicon" = {
          format = icon "f313";
          tooltip = false;
        };

        "custom/suspend" = {
          format = icon "f186";
          on-click = "systemctl suspend";
          tooltip = false;
        };

        "custom/reboot" = {
          format = icon "f021";
          on-click = "systemctl reboot";
          tooltip = false;
        };

        "custom/poweroff" = {
          format = icon "f011";
          on-click = "systemctl poweroff";
          tooltip = false;
        };

        "hyprland/workspaces" = {
          all-outputs = true;
          format = "{icon}";
          persistent-workspaces."*" = [ 1 2 3 4 5 6 ];
          format-icons = {
            "1" = "み";
            "2" = "ん";
            "3" = "な";
            "4" = "で";
            "5" = "レ";
            "6" = "イ";
            "7" = "ン";
            "8" = "を";
            "9" = "愛";
            "10" = "そ";
            "11" = "う";
            "games" = icon "f11b";   # новая строка
          };
        };

        tray = {
          icon-size = 18;
          spacing = 10;
          # Слева имя, под которым приложение сидит в трее
          icons = {
            "TelegramDesktop" = "${trayIcon "f2c6"}";
            "spotify" = "${trayIcon "f1bc"}";
            "vesktop" = "${trayIcon "f1ff"}";
            "steam" = "${trayIcon "f1b6"}";
          };
        };

        # Значки запущенных программ: клик переключает на окно
        "wlr/taskbar" = {
          format = "{icon}";
          icon-size = 18;
          tooltip-format = "{title}";
          on-click = "activate";
          on-click-middle = "close";
        };

        "custom/lyrics" = {
          format = "${icon "f001"} {}";
          exec = "waybar-lyric";
          return-type = "json";
          restart-interval = 5;
          tooltip = false;
          on-click = "playerctl play-pause";
          on-click-right = "playerctl next";
        };

        "custom/wallpaper" = {
          format = icon "f03e";
          tooltip-format = "ЛКМ: Выбрать обои\nПКМ: Случайные обои";
          on-click = "${pkgs.waypaper}/bin/waypaper";
          on-click-right = "${pkgs.waypaper}/bin/waypaper --random";
        };

        # При наведении на значок выезжают приложения
        "group/mixer" = {
          orientation = "inherit";
          drawer = {
            transition-duration = 300;
            transition-left-to-right = false;
          };
          modules = [ "pulseaudio" "custom/app0" "custom/app1" "custom/app2" "custom/app3" ];
        };

        pulseaudio = {
          format = "{icon}";
          format-muted = icon "f026";
          tooltip-format = "{volume}%";
          format-icons = {
            headphone = icon "f025";
            headset = icon "f025";
            default = [ (icon "f026") (icon "f027") (icon "f028") ];
          };
          on-click = "${pkgs.wireplumber}/bin/wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        };

        "pulseaudio/slider" = {
          min = 0;
          max = 100;
          orientation = "horizontal";
        };

        "custom/app0" = appSlot 0;
        "custom/app1" = appSlot 1;
        "custom/app2" = appSlot 2;
        "custom/app3" = appSlot 3;

        # При наведении на время выезжают дни недели
        "group/date" = {
          orientation = "inherit";
          drawer = {
            transition-duration = 300;
            transition-left-to-right = false;
          };
          modules = [ "clock" "custom/week" ];
        };

        clock = {
          format = "{:%H:%M}";
          tooltip = false;
        };

        "custom/week" = {
          exec = "${weekDays}";
          return-type = "json";
          interval = 60;
          tooltip = false;
        };

        "hyprland/language" = {
          format = "{}";
          format-en = "EN";
          format-ru = "RU";
          on-click = "hyprctl switchxkblayout all next";
        };
      }
    ];
  };
}
