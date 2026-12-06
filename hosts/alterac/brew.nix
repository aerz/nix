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
        rev = "09d5f996cd3924315bc9211a8770f350aaa94028";
        sha256 = "1hk55szq7wkjkb3ps8gsd8q7fpirm3rbpxc1azbixl51hdj5q1w4";
      };
      "homebrew/homebrew-cask" = pkgs.fetchFromGitHub {
        owner = "homebrew";
        repo = "homebrew-cask";
        rev = "af4c10bd000660b18985700bf76fb555fe148de5";
        sha256 = "11pm7bcfcr9hhmp05d4chfnk9hs13q75d5aqy3m8w42s6cidm5j0";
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
        rev = "0a387923d61aaa6a18955425fd1a11328cf30c83";
        sha256 = "1xp9bqsaxlwx70lpqfbkyfbfid2jck4rscx79jz8shc301za49r3";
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
