{
  description = "nix server flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    nixvim.url = "github:spectrum36/shark-nixvim";
  };

  outputs = { self, nixpkgs, home-manager, nixvim, ... }@inputs: 
  let
    system = "x86_64-linux";
  in
  {
    nixosConfigurations.nix-node = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
        }
        { 
          environment.systemPackages = [
            nixvim.packages.${system}.default
          ];
        }
      ];
    };
  };
}
