{config, pkgs, ... }: {
  imports = [
    ./fire.nix
    ./common.nix
  ];
  services.k3s = {
    role = "server";
    clusterInit = false;
    serverAddr = "https://192.168.1.237:6443";
  };

  environment.systemPackages = with pkgs; [
    kubernetes-helm
    fluxcd
  ];
}
