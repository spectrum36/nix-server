{ pkgs, lib, ... }: {
  sops ={
    age.keyFile = "/home/spec/.config/sops/age/keys.txt";
    defaultSopsFile = ./secrets.yaml;
    secrets = {
      "token" = {
        mode = "0400";
      };
    };
  };


  boot = {
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot.enable = true;
    };
    kernelPackages = pkgs.linuxPackages_latest;
    supportedFilesystems = [ "nfs" ];
  };

  #shared packages
  environment.systemPackages = with pkgs; [
    cloudflared
    sops
    age
    docker
    docker-compose
    ffmpeg
    gcc
    gh
    git
    htop
    kitty
    tailscale
    tmux
    zsh
  ];

  #nerdonts incase i ever neeed to look at these things in person
  fonts.packages = builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts);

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

  networking.networkmanager.enable = true;

  nix = {
    settings = {
      tarball-ttl = 0;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
    };
  };
  nixpkgs.config = {
    allowUnfree = true;
    allowUnsupportedSystem = true;
  };

  programs = {
    #making my cicd script play well with nushell
    bash = {
      interactiveShellInit = ''
        if ! [ "$TERM" = "dumb" ] && [ -z "$BASH-_EXECUTION_STRING" ]; then
          exec nu
        fi
      '';
    };
    nushell = {
      enable = true;
      environmentVariables = {
        KUBECONFIG = "/etc/rancher/k3s/k3s.yaml";
        config.buffer_editor = "/run/current-system/sw/bin/nvim";
      };
    };
    fish = {
      enable = true;
    };

    git = {
      enable = true;
      config = {
        user = {
          name = "spectrum36";
          email = "aidanrm36@gmail.com";
        };
        init.defaultBranch = "main";
      };
    };
  };

  #shared service configuration
  services = {
    openssh = {
      enable = true;
      settings = {
        streamLocalBindUnlink = "yes";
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
  };

  time.timeZone = "America/Chicago";

  users = {
    extraUsers.spec = {
      shell = pkgs.nushell;
    };
    users = {
      spec = {
        isNormalUser = true;
        extraGroups = [
          "networkmanager"
          "wheel"
          "docker"
          "k3s"
        ];
      };
    };
  };

  virtualisation.docker.enable = true;

}
