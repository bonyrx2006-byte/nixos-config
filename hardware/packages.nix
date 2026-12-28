{ pkgs, ... }:
let
  antigravity = pkgs.callPackage ./antigravity.nix { };
in
{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    # Desktop apps
    tor-browser
    telegram-desktop
    vesktop
    chromium
    vlc
    qbittorrent
    simplex-chat-desktop
    v2rayn
    nicotine-plus
    feishin
    easyeffects
    lunar-client
    prismlauncher
    bitwarden-desktop
    antigravity
    sqlitebrowser

    # Python
    python314
    ruff

    # Rust
    rustc
    cargo
    clippy
    rustfmt
    rust-analyzer
    cargo-watch
    gcc
    (hiPrio uutils-coreutils-noprefix)

    # CLI utils
    ansible
    fastfetch
    btop
    unzip
    zip
    _7zz
    unrar
    git
    fd
    yazi # TUI
    zoxide # modern "cd"
    eza # modern "ls"
    zathura # vim-like pdf reader
    playerctl
    qemu # virtualization
    quickemu

    # IP utils
    whois
    mtr
    traceroute
    dig
  ];
}
