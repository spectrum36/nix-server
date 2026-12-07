{
  description = "pain-node flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim.url = "github:spectrum36/shark-nixvim";
    sharktasks.url = "github:spectrum36/shark-task";
    gasTrack.url = "path:/home/spec/Projects/go/gas-go";
  };

  outputs ={
    self,
    gasTrack,
    nixpkgs,
    home-manager,
    nixvim,
    sharktasks,
    ...
    }@inputs:
    let
      system = "x86_64-linux";
    in {
      nixosConfigurations.torment-node = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs; };
        modules = [
          ./configuration.nix
          sharktasks.nixosModules.default
          home-manager.nixosModules.home-manager
          gasTrack.nixosModules.default
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            #home-manager.users.spec = import ./home/home.nix;
          }
          {
            environment.systemPackages = [
              nixvim.packages.${system}.default
              nixvim.packages.${system}.pvim
            ];
          }
        ];
      };
    };
}
