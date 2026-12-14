{
  services.k3s = {
    enable = true;
    role = "server";
    token = "random sops thing";
    serverAddr = "https://192.168.1.235:6443";
  };
}
