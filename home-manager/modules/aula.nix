{ pkgs, ... }:
let
  py = pkgs.python3.withPackages (ps: [ ps.hidapi ]);
in
{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "aula";
      text = ''exec ${py}/bin/python ${./aula.py} "$@"'';
    })
  ];
}
