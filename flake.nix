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
      common = [
        sops-nix.nixosModules.sops
        home-manager.nixosModules.home-manager
        ./shared.nix
        {
          home-manager = {
            backupFileExtension = "bak";
            overwriteBackup = true;
            useGlobalPkgs = true;
            useUserPackages = true;
            extraSpecialArgs = { inherit inputs ; };
            users.spec = ./home/home.nix;
          };
          environment.systemPackages = [
            nixvim.packages.${system}.default
            nixvim.packages.${system}.pvim
          ];
        }
      ];
    in {
      modules = {
        torment-node = common ++ [
          ./k3s/main.nix
          ./hosts/torment-node/configuration.nix
          sharktasks.nixosModules.default
          gasTrack.nixosModules.default
        ];

        nix-node = common ++ [
          ./k3s/node.nix
          ./hosts/nix-node/configuration.nix
        ];

        woke-node = common ++ [
          ./k3s/node.nix
          ./hosts/woke-node/configuration.nix
        ];
      };
    };
}
