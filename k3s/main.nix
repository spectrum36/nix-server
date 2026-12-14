{config, ... }: {
  services.k3s = {
    enable = true;
    role = "server";
    clusterInit = true;
    token = config.sops.secrets."k3s/token".path;
  };
}
