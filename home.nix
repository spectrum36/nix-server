{ config, pkgs, ... }: {
  home = {
    stateVersion = "26.11";
  };

  programs = {
    nushell = {
      enable = true;

      #completions
      carapace = {
        enable = true;
        enableNushellIntegration = true;
      };
      environmentVariables = {
        KUBECONFIG = "/etc/rancher/k3s/k3s.yaml";
      };
    };
  };
}
