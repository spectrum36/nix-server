# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ./media-stack.nix
  ];
  home-manager.users.spec = {
    home.stateVersion = "26.05";
  };

  nixpkgs.config.allowUnsupportedSystem = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Bootloader.
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    kernelPackages = pkgs.linuxPackages_latest;
  };
  networking = {
    hostName = "nix-node"; # Define your hostname.
    networkmanager.enable = true;
    firewall.enable = false;
  };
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

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users = {
    "spec" = {
      isNormalUser = true;
      description = "spectrum";
      extraGroups = [
        "networkmanager"
        "wheel"
        "docker"
      ];
    };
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
      ];
     };
    }
   ];
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    kitty
    nano
    tailscale
    zsh
    tmux
    git
    gh
    docker
    docker-compose
    gcc
    go
    python314
    python314Packages.pip
    python314Packages.venvShellHook
    cloudflared
    niv
    ffmpeg
    wget
    htop
    deno
    sysstat
  ];

  environment.variables = {
    NIXPKGS_ALLOW_UNFREE = "1";
  };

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

  #zsh setup
  users.extraUsers.spec = {
    shell = pkgs.fish;
  };

  #fish config
  programs.fish = {
    enable = true;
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
    cloudflared = {
      enable = true;
      tunnels = {
        "6a7116e8-773a-4f7f-8104-45ea9b7a8b03" = {
          credentialsFile = "/etc/cloudflared/6a7116e8-773a-4f7f-8104-45ea9b7a8b03.json";
          default = "http_status:404";

          ingress = {
            "jelly.torment-nexus.org" = "http://localhost:8096";
            "book.torment-nexus.org" = "http://localhost:8090";
            "navi.torment-nexus.org" = "http://localhost:4533";
            "muse.torment-nexus.org" = "http://localhost:4533";
          };
        };
      };
    };

    tailscale.enable = true;

    xserver.xkb = {
      layout = "us";
      variant = "";
    };

    logind.settings.Login = {
      HandleLidSwitch = "ignore";
      HandleLidSwitchExternalPower = "ignore";
      HandleLidSwitchDocked = "ignore";
    };
    openssh.enable = true;
    nfs.server.enable = true;
    nfs.server.exports = ''
      /home/spec *(rw,no_subtree_check,no_root_squash)
      /mnt/extdrive/media-store *(rw,no_subtree_check,no_root_squash)
    '';
  };

  #docker setup
  virtualisation.docker.enable = true;
}
