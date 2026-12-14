{
  services.k3s = {
    enable = true;
    role = "server";
    clusterInit = true;
    token = "random sops thing";
  };
}
