{pkgs, config, ... }: {
  imports = [
    ./fire.nix
    ./common.nix
  ];
  services.k3s = {
    role = "server";
    serverAddr = "https://192.168.1.235:6443";
  };
}
