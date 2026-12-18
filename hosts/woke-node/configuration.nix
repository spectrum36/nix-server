# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, ... }:

{
  imports = [
    ./nfs.nix
  ];
  networking.hostName = "woke-node";

  environment.systemPackages = with pkgs; [
  ];

  system.stateVersion = "26.05";

  security.sudo.extraRules = [
    {
      users = [ "spec" ];
      commands = [
        {	
          command = "/run/current-system/sw/bin/nixos-rebuild";
          options = [ "NOPASSWD" ];
        }
        {	
          command = "/run/current-system/sw/bin/git";
          options = [ "NOPASSWD" ];
        }
	{	
          command = "/run/current-system/sw/bin/nix";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];

}

