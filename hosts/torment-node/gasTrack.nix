{
  services.gasTrack = {
    enable = true;
    settings = {
      pubUrl = "https://ntfy.sh/gasPrice";
      privUrl = "http://torment-node:5030/gasTest";
      alertUrl = "http://tormenr-node:5030/gasTest";
      stores = [
        [ 821 1920 ]
        [ 820 143 ]
        [ 819 143 ]
      ];
    };
  };
}
