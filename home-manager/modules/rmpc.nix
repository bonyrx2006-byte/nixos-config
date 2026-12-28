{ pkgs, ... }:
{
  # Включаем сервер MPD
  services.mpd = {
    enable = true;
    musicDirectory = "/home/bony/Downloads/Music"; # Укажи путь к папке с твоей музыкой
    extraConfig = ''
      audio_output {
        type "pipewire"
        name "PipeWire Sound Server"
      }
    '';
  };

  # Твой клиент rmpc
  home.packages = with pkgs; [
    rmpc
    mpc
  ];
}
