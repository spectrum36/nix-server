{
  description = "nixslop and flakeslop";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-master.url = "github:NixOS/nixpkgs/master";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia.url = "github:noctalia-dev/noctalia";
    nixvim.url = "github:spectrum36/shark-nixvim";
    ftlman = {
      url ="github:afishhh/ftlman";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    home-manager,
    nixpkgs,
    nixpkgs-master,
    nixvim,
    noctalia,
    self,
    sops-nix,
    ftlman,  
    ...
    }@inputs:
    let
      system = "x86_64-linux";
    in {
      nixosConfigurations.nix-node = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/nix-node/configuration.nix
          ./hardware-configuration.nix
        ];
      };
      nixosConfigurations.torment-node = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/nix-node/configuration.nix
          ./hardware-configuration.nix
        ];
      };

  };
}
