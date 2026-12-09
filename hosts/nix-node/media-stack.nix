{ config, pkgs, ... }:{
  #media services
  systemd.services = {
    slskd = {
      enable = true;
      after = [ "network.target"  "docker.target" ];
      wantedBy = [ "multi-user.target" ];
      description = "slskd";
      serviceConfig = {
        ExecStart = ''/run/current-system/sw/bin/docker compose -f /etc/nixos/hosts/nix-node/compose/slskd.yaml up'';
        ExecStop = ''/run/current-system/sw/bin/docker compose -f /etc/nixos/hosts/nix-node/compose/slskd.yaml down'';
      };
    };
    
    jellyfin = {
      enable = true;
      after = [ "network.target" ];
      wantedBy = [ "multi-user.target" "docker.target" ];
      description = "jellyfin";
      serviceConfig = {
        ExecStart = ''/run/current-system/sw/bin/docker compose -f /etc/nixos/hosts/nix-node/compose/jellyfin.yaml up'';
        ExecStop = ''/run/current-system/sw/bin/docker compose -f /etc/nixos/hosts/nix-node/compose/jellyfin.yaml down'';
      };
    };

    kavita = {
      enable = false;
      after = [ "network.target" ];
      wantedBy = [ "multi-user.target" "docker.target"] ;
      description = "kavita";
      serviceConfig = {
        ExecStart = ''/run/current-system/sw/bin/docker compose -f /etc/nixos/hosts/nix-node/compose/kavita.yaml up'';
        ExecStop = ''/run/current-system/sw/bin/docker compose -f /etc/nixos/hosts/nix-node/compose/kavita.yaml down'';
      };
    };

    metube = {
      enable = true;
      after = [ "network.target" "docker.target" ];
      wantedBy = [ "multi-user.target" ];
      description = "metube";
      serviceConfig = {
        ExecStart = ''/run/current-system/sw/bin/docker compose -f /etc/nixos/hosts/nix-node/compose/metube.yaml up'';
        ExecStop = ''/run/current-system/sw/bin/docker compose -f /etc/nixos/hosts/nix-node/compose/metube.yaml down'';
      };
    };
    /*
    qbittorrent = {
      enable = false;
      after = [ "network.target" "docker.target" ];
      wantedBy = [ "multi-user.target" ];
      description = "qbittorrent";
      serviceConfig = {
        ExecStart = ''/run/current-system/sw/bin/docker compose -f /etc/nixos/compose/qbittorrent.yaml up'';
        ExecStop = ''/run/current-system/sw/bin/docker compose -f /etc/nixos/compose/qbittorrent.yaml down'';
      };
    };
    */
    bazarr = {
      enable = false;
      after = [ "network.target" ];
      wantedBy = [ "multi-user.target" "docker.target" ];
      description = "bazarr";
      serviceConfig = {
        ExecStart = ''/run/current-system/sw/bin/docker compose -f /etc/nixos/hosts/nix-node/compose/bazarr.yaml up'';
        ExecStop = ''/run/current-system/sw/bin/docker compose -f /etc/nixos/hosts/nix-node/compose/bazarr.yaml down'';
      };
    };
  };

  #servarr shit
  services = {
    sonarr = {
      enable = false;
      dataDir = "/var/lib/sonarr";
      openFirewall = true;
      user = "sonarr";
    };
    radarr = {
      enable = false;
      dataDir = "/var/lib/radarr";
      openFirewall = true;
    };
    prowlarr = {
      enable = true;
      openFirewall = true;
    };
    lidarr = {
      enable = true;
      dataDir = "/home/spec/media/music/lidarr";
      openFirewall = true;
      user = "spec";
    };
    flaresolverr = {
      enable = true;
      openFirewall = true;
      port = 8191;
    };
  };

  #qbittorrent
  services.qbittorrent = {
    enable = true;
    torrentingPort = 6881;
    webuiPort = 5033;
    openFirewall = true;
    user = "spec";
  };

  #navidrome
  services.navidrome = {
    enable = true;
    settings.MusicFolder = "/mnt/music/";
    settings.Address = "0.0.0.0";
    openFirewall = true;
  };
}
