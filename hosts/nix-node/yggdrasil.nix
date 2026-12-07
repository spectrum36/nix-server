{ config, lib, ... }:

let
  address = "202:29b5:78df:9502:a871:ef1f:1a3c:2c3a";
  prefix = "302:29b5:78df:9502::/64";
in
{
  services.yggdrasil = {
    enable = true;
    persistentKeys = true;
    settings = {
      Peers = [
        "tcp://mn.us.ygg.triplebit.org:9000"
        "tls://ygg-google.axxa.dev:18080"

      ];
      NodeInfo = {
        name = "shark-node";
      };
    };
  };

  boot.kernel.sysctl."net.ipv6.all.forwarding" = 1;

  networking.interfaces.eth0.ipv6.addresses = [
    {
    address = prefix + "::1";
    prefixLength = 64;
    }
  ];
  
  services.radvd = {
    enable = true;
    config = ''
      interface eth0
      {
        AdvSendAdvert on;
        prefix ${prefix}::/64 {
          AdvOnLink on;
          AdvAutonomous on;
        };
        route 200::/8 {};
      };
    '';
  };
}
