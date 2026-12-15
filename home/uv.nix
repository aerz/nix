{...}: {
  programs.uv = {
    enable = true;
    settings = {
      exclude-newer = "7 days";
      python-downloads = "manual";
      python-preference = "system";
    };
  };
}
