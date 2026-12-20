# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./media-stack.nix
  ];
  home-manager.users.spec = {
    home.stateVersion = "26.05";
  };

  networking = {
    hostName = "nix-node"; # Define your hostname.
    firewall.enable = true;
  };

  users.users = {
    "shak" = {
      isNormalUser = true;
      description = "stinky";
    };
  };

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

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    cloudflared
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

  #fish config
  programs.fish = {
    interactiveShellInit = ''
      alias update="sudo nix flake update nixvim --flake /etc/nixos && sudo nixos-rebuild switch --flake /etc/nixos"
      alias upgrade="sudo nix flake update --flake /etc/nixos && sudo nixos-rebuild switch --flake /etc/nixos --upgrade"
      alias nix-test="sudo nixos-rebuild test"
      alias config="sudo nvim /etc/nixos/configuration.nix";
      alias nomad="/home/spec/Projects/python/nomadnet/.venv/bin/nomadnet"
    '';
  };

  # services setup
  services = {
    nfs.server = {
      enable = true;
      exports = ''
        /home/spec *(rw,no_subtree_check,no_root_squash)
        /home/spec/jellyfin *(rw,no_subtree_check,no_root_squash)
      '';
    };
  };
}
