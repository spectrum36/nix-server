# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ lib, pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    #./factorio.nix
    ./sudoless.nix
    ./samba.nix
    ./gasTrack.nix
    ./hardware-configuration.nix
  ];

  networking.hostName = "torment-node"; # Define your hostname.
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];


  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    python314Packages.rns
    python314Packages.nomadnet
  ];

  # List services that you want to enable:
  services = {
    ntfy-sh = {
      enable = true;
      settings = {
        base-url = "http://torment-node";
        listen-http = ":5030";
      };
    };
  };

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  system.stateVersion = "26.05"; # Did you read the comment?

  #fish
  programs.fish = {
    interactiveShellInit = ''
      alias update="sudo nix flake update nixvim --flake /etc/nixos && sudo nixos-rebuild switch  --impure"
      alias upgrade="sudo nix flake update --flake /etc/nixos && sudo nixos-rebuild switch --upgrade --impure"
      alias nix-test="sudo nixos-rebuild test"
      alias config="sudo nvim /etc/nixos/configuration.nix";
      alias nomad="/home/spec/Projects/python/nomadnet/.venv/bin/nomadnet"
    '';
  };

  #ftp/nfs stuff
  services = {
    vsftpd = {
      enable = true;
      writeEnable = true;
      localUsers = true;
    };
    
    nfs.server = {
      enable = true;
      exports = ''
        /home/spec *(rw,no_subtree_check,no_root_squash)
      '';
    };
    
    sharktasks-server = {
      enable = false;
      settings.port = 8089;
    };
  };

  #systemd = {
  #  timers."gasTrackJob" = {
  #    wantedBy = [ "timers.target" ];
  #    timerConfig = {
  #      OnCalendar = "*-*-* *:00:00";
  #      Unit = "gasTrackJob.service";
  #      Persistent = true;
  #    };
  #  };
  #  services."gasTrackJob" = {
  #    script = "/home/spec/Projects/python/gas-track-for-job/.venv/bin/python /home/spec/Projects/python/gas-track-for-job/gas.py";
  #    serviceConfig = {
  #      Type = "oneshot";
  #      User = "root";
  #    };
  #    unitConfig.X-OnlyManualStart = true;
  #  };
  #};
}
