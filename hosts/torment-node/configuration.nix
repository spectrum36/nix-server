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

  # Use the systemd-boot EFI boot loader.
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    kernelPackages = pkgs.linuxPackages_latest;
  };

  networking.hostName = "torment-node"; # Define your hostname.
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Chicago";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Define a user account. Don't forget to set a password with 'passwd'.
  users.users."spec" = {
    isNormalUser = true;
    description = "spectrum";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
    ];
  };
  users.extraUsers.spec = {
    shell = pkgs.fish;
  };
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    wget
    cmatrix
    kitty
    docker
    docker-compose
    python314
    gh
    zsh
    freshfetch
    htop
    tmux
    lshw
    go
    python314Packages.rns
    python314Packages.nomadnet
  ];

  # List services that you want to enable:
  services = {
    openssh.enable = true;
    xserver.xkb = {
      layout = "us";
      variant = "";
    };
    tailscale.enable = true;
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
  services.logind.settings.Login = {
    HandleLidSwitch = "ignore";
    HandleLidSwitchDocked = "ignore";
    HandleLidSwitchExternalPower = "ignore";
  };

  #nerdfonts
  fonts.packages = builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts);

  #fish
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      alias update="sudo nix flake update nixvim --flake /etc/nixos && sudo nixos-rebuild switch  --impure"
      alias upgrade="sudo nix flake update --flake /etc/nixos && sudo nixos-rebuild switch --upgrade --impure"
      alias nix-test="sudo nixos-rebuild test"
      alias config="sudo nvim /etc/nixos/configuration.nix";
      alias nomad="/home/spec/Projects/python/nomadnet/.venv/bin/nomadnet"
    '';
  };

  #git
  programs.git = {
    enable = true;
    config = {
      user = {
        name = "spectrum36";
        email = "aidanrm36@gmail.com";
      };
      init.defaultBranch = "main";
    };
  };

  #enable docker
  virtualisation.docker.enable = true;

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
      enable = true;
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
