{ pkgs, ... }: {config, pkgs, ... }: {
  imports = [
    ./fire.nix
    ./common.nix
  ];
  services.k3s = {
    role = "server";
    clusterInit = true;
  };

  environment.systemPackages = with pkgs; [
    kubernetes-helm
    fluxcd
  ];
}
