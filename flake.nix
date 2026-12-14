{
  description = "nixslop and flakeslop";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim.url = "github:spectrum36/shark-nixvim";
    sharktasks.url = "github:spectrum36/shark-task";
    gasTrack.url = "github:spectrum36/gas-track-job-go";
  };

  outputs = {
    home-manager,
    gasTrack,
    sharktasks,
    nixpkgs,
    nixvim,
    self,
    sops-nix,
    ...
    }@inputs:
    let
      system = "x86_64-linux";
    in {
      nixosConfigurations = {
        torment-node = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [
            ./shared.nix
            ./k3s/main.nix
            ./k3s/fire.nix
            ./hosts/torment-node/configuration.nix
            sharktasks.nixosModules.default
            sops-nix.nixosModules.sops
            gasTrack.nixosModules.default
            {
              environment.systemPackages = [
                nixvim.packages.${system}.default
                nixvim.packages.${system}.pvim
              ];
            }
          ];
        };

        nix-node = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./shared.nix
            ./k3s/node.nix
            ./k3s/fire.nix
            ./hosts/nix-node/configuration.nix
            home-manager.nixosModules.home-manager
            sops-nix.nixosModules.sops
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
            }
            { 
              environment.systemPackages = [
                nixvim.packages.${system}.default
                nixvim.packages.${system}.pvim 
              ];
            }
          ];
        };
        woke-node = nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            ./shared.nix
            ./k3s/node.nix
            ./k3s/fire.nix
            ./hosts/woke-node/configuration.nix
            sops-nix.nixosModules.sops
            {
              environment.systemPackages = [
                nixvim.packages.${system}.default
                nixvim.packages.${system}.pvim
              ];
            }
          ];
        };
      };
    };

}
