{ pkgs, ... }: { config, ... }: {
  services = {
    k3s = {
      enable = true;
      token = config.sops.secrets."token".path;
      extraFlags = toString [
        "--write-kubeconfig-mode 0640"
        "--write-kubeconfig-group k3s"
      ];
    };
    openisci = {
      enable = true;

    };
  };

  environment.variables.KUBECONFIG = "/etc/rancher/k3s/k3s.yaml";

  environment.systemPackages = with pkgs; [
    openisci
  ];
}
