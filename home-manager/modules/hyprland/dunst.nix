{ config, ... }:
let
  # Берем цвета напрямую из Stylix
  colors = config.lib.stylix.colors;
in
{
  services.dunst = {
    enable = true;

    settings = {
      global = {
        width = 300;
        height = "(0, 300)";
        origin = "top-right";
        offset = "(10, 50)";

        progress_bar = true;
        progress_bar_height = 10;
        progress_bar_frame_width = 1;
        progress_bar_min_width = 150;
        progress_bar_max_width = 300;
        
        # Желтый акцент
        highlight = "#${colors.base0A}";

        padding = 8;
        horizontal_padding = 8;
        text_icon_padding = 8;
        frame_width = 2;
        gap_size = 0;
        separator_height = 2;
        separator_color = "frame";
        corner_radius = 8;

        # Шрифт берем из Stylix
        font = "${config.stylix.fonts.monospace.name} 10";
        format = "<b>%s</b>\\n%b";
        markup = "full";
        alignment = "left";
        vertical_alignment = "center";
        ellipsize = "middle";

        icon_position = "left";
        min_icon_size = 32;
        max_icon_size = 80;

        sort = "yes";
        idle_threshold = 120;
        show_age_threshold = 60;
        sticky_history = "yes";
        history_length = 20;

        # Основные цвета
        background = "#${colors.base00}cc";
        foreground = "#${colors.base05}";
        frame_color = "#${colors.base0D}";
        timeout = 10;
      };

      urgency_low = {
        background = "#${colors.base00}cc";
        foreground = "#${colors.base03}";
        frame_color = "#${colors.base03}";
        timeout = 4;
      };

      urgency_normal = {
        background = "#${colors.base00}cc";
        foreground = "#${colors.base05}";
        frame_color = "#${colors.base0A}";
        timeout = 6;
      };

      urgency_critical = {
        background = "#${colors.base00}cc";
        foreground = "#${colors.base08}";
        frame_color = "#${colors.base08}";
        timeout = 0;
      };
    };
  };
}
