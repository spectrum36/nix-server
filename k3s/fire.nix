{
  networking.firewall = {
    allowedTCPPorts = [
      6443
      2379
      2380
      2049
      111
      50300
    ];

    allowedUDPPorts = [
      8472
    ];
  };
}
