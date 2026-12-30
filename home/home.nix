{ config, pkgs, ... }: {
  imports = [
    ./nushell/nushell.nix
    ./fish/fish.nix
  ];
  home = {
    stateVersion = "26.11";
  };
}
