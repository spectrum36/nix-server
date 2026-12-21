{ pkgs, config, ... }: {
  services = {
    k3s = {
      enable = true;
      tokenFile = config.sops.secrets."token".path;
      extraFlags = toString [
        "--write-kubeconfig-mode 0640"
        "--write-kubeconfig-group k3s"
        "--disable=local-storage"
      ];
    };
    openiscsi = {
      enable = true;
      name = "iqn.2024-09.tld.org.your:nixos-hostname";
    };
  };

  environment.variables.KUBECONFIG = "/etc/rancher/k3s/k3s.yaml";

  environment.systemPackages = with pkgs; [
    nfs-utils
    lsscsi
    sg3_utils
    multipath-tools
    openiscsi
  ];

  systemd.tmpfiles = {
    rules = [
      "L+ /usr/local/bin - - - - /run/current-system/sw/bin"
      "d /var/lib/longhorn 0755 root root -"
      "h /var/lib/longhorn - - - - +C"
      "z /etc/rancher/k3s/k3s.yaml 0644 spec users - -"
    ];
  };
}
