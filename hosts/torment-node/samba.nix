{ config, lib, pkgs, ... }:

{
  services.samba = {
    enable = true;
    openFirewall = true;
    settings = {
      global = {
        "workgroup" = "WORKGROUP";
        "server string" = "torment-node";
        "netbios name" = "torment-node";
        "security" = "user";
        "guest account" = "nobody";
        "map to guest" = "bad user";
        # Allow LAN (192.168.x.x), Tailscale (100.x.x.x), and localhost
        "hosts allow" = "192.168. 100. 127.0.0.1 localhost";
        "hosts deny" = "0.0.0.0/0";
        "log level" = 1;
      };
      "samba" = {
        "path" = "/home/spec/samba";
        "browseable" = "yes";
        "read only" = "no";
        "guest ok" = "yes";
        "create mask" = "0644";
        "directory mask" = "0755";
        "force user" = "spec";
        "force group" = "users";
      };
    };
  };

  # Add spec to the samba group for usershare support
  users.users.spec.extraGroups = [ "samba" ];
}
