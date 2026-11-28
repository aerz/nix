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
        rev = "5d2a6f497b5bab5f1938ea3347cbc9377b80e49c";
        sha256 = "0d0fl6jg5yjqym65ja9smci8pswda4k4d69fscpvkgbcgl4dsfsf";
      };
      "homebrew/homebrew-cask" = pkgs.fetchFromGitHub {
        owner = "homebrew";
        repo = "homebrew-cask";
        rev = "99d9f99643ec291696f6bebb1fe0469adb57c8ab";
        sha256 = "0isnhrmarpbs2fr971wr25vg44bwliyrm4x2ivg9dj16x0b42pfh";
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
        rev = "11e77a053782b2b6d77c7ce77b89c198199bfb8e";
        sha256 = "108rl84d07ym4ka73zxsk0j1ky1nkrbci3cy2pp3g28axcrnk4m8";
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
      "dimble"
      "helium-browser"
      "imageoptim"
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
