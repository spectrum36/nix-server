{config, ... }: {
  sops.secrets."k3s/token" = {
    owner = "k3s";
    mode = "0400";
  };

  services.k3s = {
    enable = true;
    role = "server";
    clusterInit = true;
    token = config.sops.secrets."k3s/token".path;
  };
}
