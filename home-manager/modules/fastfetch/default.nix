{ config, lib, ... }:
let
  c = config.lib.stylix.colors;
  esc = builtins.fromJSON ''"\u001b"'';
  names = [ "00" "01" "02" "03" "04" "05" "06" "07" "08" "09" "0A" "0B" "0C" "0D" "0E" "0F" ];
  cell = n:
    "${esc}[48;2;${c."base${n}-rgb-r"};${c."base${n}-rgb-g"};${c."base${n}-rgb-b"}m  ${esc}[0m";
  palette = " " + lib.concatMapStrings cell names;
in
{
  programs.fastfetch = {
    enable = true;
    settings = {
      "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";
      display = {
        color = "hidden_"; # "magenta";
        separator = "    ";
      };
#      logo = {
#        type = "file";
#        source = ./logo3.txt;
#        padding.right = 3;
#      };
      modules = [
        {
          type = "custom";
          format = " System";
        }
        {
          type = "title";
          key = " ";
        }
        {
          type = "os";
          key = " 󱄅";
          format = "{3}";
        }
        {
          type = "kernel";
          key = " ";
        }
#        {
#          type = "packages";
#          key = " 󰏗";
#        }
        {
          type = "custom";
          format = " ────────────────────────────────";
        }
        {
          type = "custom";
          format = " Hardware";
        }
        {
          type = "cpu";
          key = " ";
          format = "{}";
        }
        {
          type = "gpu";
          key = " ";
          format = "{1}, {3}";
        }
        {
          type = "memory";
          key = " ";
          format = "{1} / {2}";
        }
        {
          type = "disk";
          key = " ";
          format = "{1} / {2}";
        }
        {
          type = "custom";
          format = " ────────────────────────────────";
        }
        {
          type = "custom";
          format = " Profile";
        }
        {
          type = "wm";
          key = " 󰖯";
          format = "{}";
        }
        {
          type = "terminal";
          key = " ";
        }
        {
          type = "shell";
          key = " ";
        }
        {
          type = "custom";
          format = " ────────────────────────────────";
        }
        {
          type = "custom";
          format = palette;
        }
      ];
    };
  };
}
