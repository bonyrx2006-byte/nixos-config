{
  programs.kitty = {
    enable = true;

    settings = {
      font_size = "15";
      confirm_os_window_close = 0;
      enable_audio_bell = false;
      remember_window_size = false;
      scrollback_lines = 2000;
      cursor_trail = 3;                    # длительность шлейфа в мс-условных единицах, 0 = выключено
      cursor_trail_decay = "0.1 0.4";      # быстрое и медленное затухание
      cursor_trail_start_threshold = 2;    # не рисовать шлейф при сдвиге на 1-2 клетки
    };
  };
}
