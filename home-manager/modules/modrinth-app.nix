{ pkgs, ... }:
{
  home.packages = with pkgs; [
    modrinth-app
  ];

  # Стабильные пути к Java для лаунчера:
  #   ~/.local/share/java/25/bin/java  (Minecraft 26.x)
  #   ~/.local/share/java/21/bin/java  (Minecraft 1.20.5 - 1.21.x)
  #   ~/.local/share/java/17/bin/java  (Minecraft 1.18 - 1.20.4)
  home.file.".local/share/java/25".source = pkgs.jdk25;
  home.file.".local/share/java/21".source = pkgs.jdk21;
  home.file.".local/share/java/17".source = pkgs.jdk17;
}
