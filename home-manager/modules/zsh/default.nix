{ pkgs, lib, ... }:
{
  programs.zsh = {
    enable = true;
    enableCompletion = true;

    autosuggestion.enable = true;
    history.size = 1000000;
    syntaxHighlighting.enable = true;

    initContent = lib.mkMerge [
      (lib.mkOrder 500 ''
        if [[ -r "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh" ]]; then
          source "''${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-''${(%):-%n}.zsh"
        fi
      '')
      (lib.mkOrder 1000 ''
        [[ ! -f ${./p10k.zsh} ]] || source ${./p10k.zsh}
        export SSH_AUTH_SOCK="$HOME/.bitwarden-ssh-agent.sock"
      '')
      # ДОБАВЬ ЭТОТ БЛОК:
      (lib.mkOrder 1100 ''
        export PATH="$HOME/.local/bin:$PATH"
      '')
    ];

    oh-my-zsh = {
      enable = true;
      plugins = [ "git" ];
    };

    plugins = [
      {
        name = "powerlevel10k";
        src = pkgs.zsh-powerlevel10k;
        file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      }
    ];

    shellAliases =
      let
        flake = "--flake ~/nix";
      in
      {
        rb = "sudo nixos-rebuild switch ${flake}";
        hms = "home-manager switch ${flake}";
        grb = "sudo nix-collect-garbage";
        upd = "sudo nixos-rebuild switch --upgrade ${flake}";
        generations = "sudo nix-env -p /nix/var/nix/profiles/system --list-generations";
        ff = "fastfetch";
        a = "yazi";
        cc = "clear";
        v = "nvim";
	ck = "tty-clock -c";
        kitty = "kitty --single-instance";
        zmenu = "sudo -E ZAPRET_CACHE_DIR=/var/lib/zapret-rust nix run github:Sergeydigl3/zapret-discord-youtube-rust";
      };
  };

  programs.mpvpaper.enable = true;

  programs.zoxide = {
    enable = true;
    options = [ "--cmd cd" ];
  };
}
