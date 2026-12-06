{pkgs, ...}: {
  nixpkgs.hostPlatform = "aarch64-darwin";

  imports = [
    ./brew.nix
    ./settings.nix
    ../../modules/darwin/emacs.nix
    ../../modules/darwin/power-management.nix
    ../../modules/overlays.nix
  ];

  nix.enable = false; # let determinate nix handle nix configuration
  determinateNix.customSettings = {
    eval-cores = 2;
  };

  programs.nix-index-database.comma.enable = true;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    users.aerz = {
      imports = [../../home];
    };
  };
  users.users.aerz.home = "/Users/aerz";
  # NOTE: manual intervention here to update /etc/shells
  # https://github.com/nix-darwin/nix-darwin/issues/1237
  users.users.aerz.shell = pkgs.fish;
  programs.fish.enable = true;

  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    # core utils
    ast-grep
    eza
    lla
    fd
    ripgrep
    nmap
    sd
    tree

    # extra utils
    btop
    dua
    duf
    dust
    dig
    procs
    jq
    tlrc
    hyperfine
    rclone
    rsync
    ffmpeg
    yt-dlp
    yq

    # misc
    brave-search-cli
    charm-freeze
    exiftool
    defaultbrowser
    octarine-cli

    # dev
    broot
    delta
    neovim
    just
    gh
    lazygit
    lnav
    jujutsu
    zellij

    # lang: go
    go
    golangci-lint

    # nix
    alejandra
    nil
    nix-du
    nurl
    update-nix-fetchgit
    nix-prefetch-git
    nix-prefetch-github
  ];

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.geist-mono
    nerd-fonts.symbols-only
    geist-font
    inter
  ];

  environment.variables = {
    EDITOR = "nvim";
    HOMEBREW_NO_ANALYTICS = "1";
  };
}
