{ pkgs, ... }:
{
  home.packages = with pkgs; [
    wf-recorder
    slurp
    libnotify # Для уведомлений о начале/конце записи

    # Создаем скрипт-переключатель
    (writeShellScriptBin "record-toggle" ''
      if pgrep -x wf-recorder > /dev/null; then
        # Если запись уже идет, останавливаем её
        pkill -SIGINT wf-recorder
        notify-send "Запись" "Остановлена"
      else
        # Если нет, запускаем запись выделенной области со звуком системы
        mkdir -p "$HOME/Videos/Recordings"
        FILENAME="$HOME/Videos/Recordings/rec-$(date +%Y%m%d-%H%M%S).mp4"
        
        # Запускаем в фоне с захватом системного звука
        wf-recorder -g "$(slurp)" --audio=@DEFAULT_MONITOR@ -f "$FILENAME" &
        
        notify-send "Запись" "Начата: $(basename "$FILENAME")"
      fi
    '')
  ];
}
