{ lib, pkgs, ... }:{
  environment.systemPackages = with pkgs; [
    factorio-headless
  ];
  
  services.factorio = {
    enable = false;
    openFirewall = true;
    game-name = "shark server";
    description = "smells fishy";
    nonBlockingSaving = true;
    mods =
    let
      inherit (pkgs) lib;
      modDir = /home/spec/Projects/factorio-mods;
      modList = lib.pipe modDir [
        builtins.readDir
        (lib.filterAttrs (k: v: v == "regular"))
        (lib.mapAttrsToList (k: v: k))
        (builtins.filter (lib.hasSuffix ".zip"))
      ];
      modToDrv = modFileName:
        pkgs.runCommand "copy-factorio-mods" {} ''
          mkdir $out
          cp ${modDir + "/${modFileName}"} $out/${modFileName}
        ''
        // { deps = []; };
    in
      builtins.map modToDrv modList;
  };
}
