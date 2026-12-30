{ config, pkgs, ... }: {
  imports = [
    ./nushell/nushell.nix
  ];
  home = {
    stateVersion = "26.11";
  };

  programs = {
    atuin = {
      enable = true;
      settings = {
        search_mode = "fuzzy";
      };
    };
  };
}
