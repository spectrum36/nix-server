{config, ... }: {
  sops.secrets."k3s/token" = {
    owner = "k3s";
    mode = "0400";
  };

  services.k3s = {
    enable = true;
    role = "server";
    serverAddr = "https://192.168.1.235:6443";
    token = config.sops.secrets."k3s/token".path;
  };
}
