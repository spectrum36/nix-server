{
  programs = {
    nushell = {
      enable = true;
      configFile.source = ./config.nu;

      environmentVariables = {
        KUBECONFIG = "/etc/rancher/k3s/k3s.yaml";
      };
    };
    #completions
    carapace = {
      enable = true;
      enableNushellIntegration = true;
    };
  };
}

