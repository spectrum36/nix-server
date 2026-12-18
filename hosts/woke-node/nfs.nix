{
  services.nfs.server = {
    enable = true;
    exports = ''
    /home/spec/music *(rw,no_subtree_check,no_root_squash)
    '';
  };
}
