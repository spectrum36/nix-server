{
  programs = {
    fish = {
      enable = true;
    };

    atuin = {
      enable = true;
      flags = [
        "--disable-up-arrow"
      ];

      settings = {
        search_mode = "fuzzy";
      };
    };
  };
}
