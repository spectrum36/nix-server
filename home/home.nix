{ config, pkgs, ... }: {
  home = {
    stateVersion = "26.11";
  };

  programs = {
    nushell = {
      enable = true;
      configFile.source = ./nushell/config.nu;

      environmentVariables = {
        KUBECONFIG = "/etc/rancher/k3s/k3s.yaml";
      };
    };
    #completions
    carapace = {
      enable = true;
      enableNushellIntegration = true;
    };

    atuin = {
      enable = true;
      settings = {
        search_mode = "fuzzy";
      };
    };
  };
}
