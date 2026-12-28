{
  description = "NIX flake config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    nixvim.url = "github:nix-community/nixvim";

    stylix.url = "github:danth/stylix";
    stylix.inputs.nixpkgs.follows = "nixpkgs";

    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    spicetify-nix.inputs.nixpkgs.follows = "nixpkgs";

    lanzaboote.url = "github:nix-community/lanzaboote/v1.1.0";
    lanzaboote.inputs.nixpkgs.follows = "nixpkgs";

    silentSDDM.url = "github:uiriansan/SilentSDDM";
    silentSDDM.inputs.nixpkgs.follows = "nixpkgs";
  
    happ-nixos.url = "git+https://codeberg.org/VOXEL0798/happ.flake.git";

    # Добавляем zapret-rust:
    zapret-rust.url = "github:Sergeydigl3/zapret-discord-youtube-rust";
    zapret-rust.inputs.nixpkgs.follows = "nixpkgs";



  };

  outputs =
    {
      nixpkgs,
      home-manager,
      stylix,
      spicetify-nix,
      nixvim,
      ...
    }@inputs:
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };

        modules = [
          ./hardware/configuration.nix
          inputs.lanzaboote.nixosModules.lanzaboote
          inputs.silentSDDM.nixosModules.default
        ];
      };

      homeConfigurations.bony = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages."x86_64-linux";
        extraSpecialArgs = { inherit inputs; };
        modules = [
          spicetify-nix.homeManagerModules.spicetify
          nixvim.homeModules.nixvim
          stylix.homeModules.stylix
          ./home.nix
        ];
      };
    };
}
