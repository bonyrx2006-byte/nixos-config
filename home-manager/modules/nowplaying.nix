{ pkgs, ... }:
{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "nowplaying";
      runtimeInputs = with pkgs; [ playerctl curl coreutils ncurses kitty ];
      bashOptions = [ ];   # без set -e, иначе скрипт падает, когда playerctl ничего не находит
      excludeShellChecks = [ "SC2155" "SC2046" "SC2086" ];
      text = builtins.readFile ./nowplaying.sh;
    })
  ];
}
