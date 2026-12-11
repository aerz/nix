{
  config,
  pkgs,
  ...
}: {
  nix-homebrew = {
    enable = true;
    autoMigrate = true;
    mutableTaps = false;
    enableRosetta = false;
    user = "aerz";

    # propagate user config path into Homebrew activation environment
    extraEnv = {
      XDG_CONFIG_HOME = config.home-manager.users.aerz.xdg.configHome;
    };

    trust = {
      formulae = [
        "anomalyco/tap/opencode-v2"
      ];
      casks = [
        "aerz/tap/kaygan"
        # "shobhit99/tap/supercmd"
      ];
    };

    # run the following command to add a tap
    # nix-prefetch-github homebrew homebrew-core --nix
    taps = {
      "homebrew/homebrew-core" = pkgs.fetchFromGitHub {
        owner = "homebrew";
        repo = "homebrew-core";
        rev = "a5eefc956c1305de891320b1b735f3c30f3f15ac";
        sha256 = "0zkb0sdqc8yyj9anw0nlglqq524s3iz6z1gmvsbxyk888zsf2aq9";
      };
      "homebrew/homebrew-cask" = pkgs.fetchFromGitHub {
        owner = "homebrew";
        repo = "homebrew-cask";
        rev = "162748dc8c726a75bda15edfbc62e5e09a71cf69";
        sha256 = "0n9w9h8nmln8z2w9n00lrzdhky79fssvp29q7zsc572mni3ahdph";
      };
      "aerz/homebrew-tap" = pkgs.fetchFromGitHub {
        owner = "aerz";
        repo = "homebrew-tap";
        rev = "3e4824c12760129053cd797824587eda36e44c08";
        sha256 = "1ffd7pnyvd9albn7lzwbjz1cxmhfil787szwdzxylcf83mxa894b";
      };
      "anomalyco/homebrew-tap" = pkgs.fetchFromGitHub {
        owner = "anomalyco";
        repo = "homebrew-tap";
        rev = "ff1d89b5ef828ac8ed6b1be733a8b66922879bff";
        sha256 = "0fji1cj80ydvz0hmkgp54xhqmdyjl8bpzavp7cfbp0jnk0qrfxky";
      };
      # "shobhit99/homebrew-tap" = pkgs.fetchFromGitHub {
      #   owner = "shobhit99";
      #   repo = "homebrew-tap";
      #   rev = "bdacf5add0d5d17ddfcfdbc4272f07bef32281bf";
      #   sha256 = "06rmzsjva437xlghxvnn9xxdssdrxx48wi5f8qrqwz3sg961payl";
      # };
    };
  };

  homebrew = {
    enable = true;

    global.autoUpdate = false;
    greedyCasks = true;

    onActivation = {
      autoUpdate = true;
      cleanup = "zap";
      upgrade = true;
      extraEnv = {};
    };

    taps = builtins.attrNames config.nix-homebrew.taps;

    brews = [
      "blueutil"
      "bitwarden-cli"
      "git"
      "pandoc"
      "pake"
      "rtk"
      "mole"
      "anomalyco/tap/opencode-v2"
      "xcode-build-server"
      "xcodegen"
    ];

    casks = [
      "codex"
      "antinote"
      "aerz/tap/kaygan"
      "betterdisplay"
      "bluesnooze"
      "brave-browser"
      "clop"
      "dimble"
      "helium-browser"
      "telegram-desktop"
      "localsend"
      "iina"
      "zen"
      "spotify"
      "pearcleaner"
      "notunes"
      "obsidian"
      "visual-studio-code"
      "keka"
      "keepassxc"
      "keyboardcleantool"
      "kitty"
      "numi"
      "raycast"
      # "shobhit99/tap/supercmd"
      "shichizip-zs"
      "shottr"
      "syncthing-app"
      "zed"
    ];

    masApps = {
      "Gifski" = 1351639930;
      "Tailscale" = 1475387142;
      "Pandan" = 1569600264;
      "Pages" = 361309726;
      "Vista" = 6760483098;
      "NordVPN" = 905953485;
      "Numbers" = 361304891;
      "Pixelmator Pro" = 1289583905;
      "Xcode" = 497799835;
    };
  };
}
