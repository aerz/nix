{
  config,
  pkgs,
  lib,
  ...
}: let
  aerospace-scripts = pkgs.stdenv.mkDerivation {
    pname = "aerospace-scripts";
    version = "1.0.0";
    src = builtins.path {
      path = ./scripts;
      name = "aerospace-scripts";
    };
    dontUnpack = true;
    nativeBuildInputs = [pkgs.swift];
    buildPhase = ''
      swiftc -O "$src/center-floating.swift" -o center-floating
      swiftc -O "$src/move-floating.swift" -o move-floating
      swiftc -O "$src/resize-floating.swift" -o resize-floating
    '';
    installPhase = ''
      install -Dm755 center-floating "$out/bin/center-floating"
      install -Dm755 move-floating "$out/bin/move-floating"
      install -Dm755 resize-floating "$out/bin/resize-floating"
    '';
  };
in {
  programs.aerospace = {
    enable = true;
    launchd.enable = true;
    settings = {
      config-version = 2;
      start-at-login = false;
      enable-normalization-flatten-containers = true;
      enable-normalization-opposite-orientation-for-nested-containers = true;
      accordion-padding = 20;
      default-root-container-layout = "tiles";
      default-root-container-orientation = "auto";
      on-focused-monitor-changed = ["move-mouse monitor-lazy-center"];
      automatically-unhide-macos-hidden-apps = false;
      persistent-workspaces = [
        "A"
        "B"
        "E"
        "G"
        "N"
        "T"
        "1"
        "2"
        "3"
        "4"
        "5"
        "6"
        "9"
        "0"
      ];
      workspace-to-monitor-force-assignment = {
        "A" = "secondary";
        "9" = "secondary";
        "0" = "secondary";
        "G" = "secondary";
      };
      on-mode-changed = [];
      key-mapping = {
        preset = "qwerty";
      };
      gaps = {
        inner.horizontal = 0;
        inner.vertical = 0;
        outer.left = 0;
        outer.bottom = 0;
        outer.top = 0;
        outer.right = 0;
      };
      mode.main.binding = {
        #alt-shift-s = "exec-and-forget open -g shottr://grab/area"
        # layout
        alt-shift-f = "layout floating tiling";
        alt-shift-enter = "fullscreen";
        alt-shift-c = "exec-and-forget ${config.xdg.configHome}/aerospace/center-floating.sh";
        alt-shift-slash = "layout tiles horizontal vertical";
        alt-shift-comma = "layout accordion horizontal vertical";
        # focus
        alt-shift-h = "focus --boundaries all-monitors-outer-frame left";
        alt-shift-j = "focus --boundaries all-monitors-outer-frame down";
        alt-shift-k = "focus --boundaries all-monitors-outer-frame up";
        alt-shift-l = "focus --boundaries all-monitors-outer-frame right";
        # move
        alt-ctrl-h = "move --boundaries all-monitors-outer-frame left";
        alt-ctrl-j = "move --boundaries all-monitors-outer-frame down";
        alt-ctrl-k = "move --boundaries all-monitors-outer-frame up";
        alt-ctrl-l = "move --boundaries all-monitors-outer-frame right";
        # workspace
        alt-ctrl-a = "workspace A";
        alt-ctrl-b = "workspace B";
        alt-ctrl-e = "workspace E";
        alt-ctrl-g = "workspace G";
        alt-ctrl-t = "workspace T";
        alt-ctrl-n = "workspace N";
        alt-ctrl-1 = "workspace 1";
        alt-ctrl-2 = "workspace 2";
        alt-ctrl-3 = "workspace 3";
        alt-ctrl-4 = "workspace 4";
        alt-ctrl-5 = "workspace 5";
        alt-ctrl-6 = "workspace 6";
        alt-ctrl-9 = "workspace 9";
        alt-ctrl-0 = "workspace 0";
        # move node to workspace
        alt-shift-1 = "move-node-to-workspace --focus-follows-window 1";
        alt-shift-2 = "move-node-to-workspace --focus-follows-window 2";
        alt-shift-3 = "move-node-to-workspace --focus-follows-window 3";
        alt-shift-4 = "move-node-to-workspace --focus-follows-window 4";
        alt-shift-5 = "move-node-to-workspace --focus-follows-window 5";
        alt-shift-6 = "move-node-to-workspace --focus-follows-window 6";
        alt-shift-9 = "move-node-to-workspace --focus-follows-window 9";
        alt-shift-0 = "move-node-to-workspace --focus-follows-window 0";
        # workspace
        alt-tab = "workspace-back-and-forth";
        alt-shift-tab = "move-workspace-to-monitor --wrap-around next";
        # mode
        alt-shift-semicolon = "mode service";
        alt-shift-r = "mode resize";
        alt-shift-period = "mode floating";
      };
      mode.service.binding = {
        esc = ["reload-config" "mode main"];
        r = ["flatten-workspace-tree" "mode main"];
        f = ["layout floating tiling" "mode main"];
        c = ["layout floating" "exec-and-forget ${config.xdg.configHome}/aerospace/center-floating.sh" "mode main"];
        backspace = ["close-all-windows-but-current" "mode main"];
        alt-shift-h = ["join-with left" "mode main"];
        alt-shift-j = ["join-with down" "mode main"];
        alt-shift-k = ["join-with up" "mode main"];
        alt-shift-l = ["join-with right" "mode main"];
      };
      mode.resize.binding = {
        esc = ["reload-config" "mode main"];
        minus = "resize smart -50";
        equal = "resize smart +50";
        shift-equal = "balance-sizes";
      };
      mode.floating.binding = {
        esc = ["mode main"];
        f = ["layout tiling" "mode main"];
        c = "exec-and-forget ${config.xdg.configHome}/aerospace/center-floating.sh";
        equal = "exec-and-forget open -g raycast://extensions/raycast/window-management/reasonable-size";
        alt-l = ["exec-and-forget open -g raycast://extensions/raycast/window-management/last-third" "mode main"];
        alt-h = ["exec-and-forget open -g raycast://extensions/raycast/window-management/first-third" "mode main"];
        h = "exec-and-forget ${config.xdg.configHome}/aerospace/move-floating.sh 0 -50";
        j = "exec-and-forget ${config.xdg.configHome}/aerospace/move-floating.sh -50 0";
        k = "exec-and-forget ${config.xdg.configHome}/aerospace/move-floating.sh 50 0";
        l = "exec-and-forget ${config.xdg.configHome}/aerospace/move-floating.sh 0 50";
        shift-h = "exec-and-forget ${config.xdg.configHome}/aerospace/resize-floating.sh -50 0";
        shift-j = "exec-and-forget ${config.xdg.configHome}/aerospace/resize-floating.sh 0 -50";
        shift-k = "exec-and-forget ${config.xdg.configHome}/aerospace/resize-floating.sh 0 50";
        shift-l = "exec-and-forget ${config.xdg.configHome}/aerospace/resize-floating.sh 50 0";
      };
      on-window-detected =
        (
          lib.map (x: {
            "if".app-id = x;
            run = "layout floating";
          }) [
            "cc.ffitch.shottr"
            "com.aerz.Kaygan"
            "com.aone.keka"
            "com.apple.ActivityMonitor"
            "com.apple.AppStore"
            "com.apple.Automator"
            "com.apple.clock"
            "com.apple.DiskUtility"
            "com.apple.finder"
            "com.apple.FontBook"
            "com.apple.iCal"
            "com.apple.keychainaccess"
            "com.tinycast.app"
            "com.apple.Photos"
            "com.apple.Preview"
            "com.apple.weather"
            "com.chabomakers.Antinote"
            "com.colliderli.iina"
            "org.localsend.localsendApp"
            "com.lowtechguys.Clop"
            "pro.betterdisplay.BetterDisplay"
            "com.jordanbaird.Ice"
            "com.tw93.MoleApp"
          ]
        )
        ++ (
          lib.map (x: {
            "if".app-id = x;
            run = "move-node-to-workspace A";
          }) [
            "ai.commandcode.desktop"
            "ai.opencode.desktop"
            "ai.opencode.desktop.dev"
            "com.deepseek.dsh"
            "com.google.antigravity"
            "com.google.antigravity-ide"
            "com.openai.codex"
            "com.stablyai.orca"
            "com.t3tools.t3code"
          ]
        )
        ++ [
          {
            "if".app-id = "com.apple.systempreferences";
            run = [
              "layout floating"
              "exec-and-forget ${config.xdg.configHome}/aerospace/center-floating.sh"
            ];
          }
          {
            "if".app-id = "org.keepassxc.keepassxc";
            run = [
              "layout floating"
              "exec-and-forget ${config.xdg.configHome}/aerospace/center-floating.sh"
            ];
          }
          {
            "if".app-id = "com.alienator88.Pearcleaner";
            run = [
              "layout floating"
              "exec-and-forget open -g raycast://extensions/raycast/window-management/almost-maximize"
            ];
          }
          {
            "if" = {
              app-id = "com.tdesktop.Telegram";
              # window-title-regex-substring = "Telegram";
            };
            run = [
              "move-node-to-workspace G"
              "layout floating"
              # "exec-and-forget open -g raycast://extensions/raycast/window-management/last-third"
            ];
          }
          {
            "if".app-id = "dev.zed.Zed";
            run = "move-node-to-workspace 2";
          }
          {
            "if".app-id = "com.microsoft.VSCode";
            run = "move-node-to-workspace 2";
          }
          {
            "if".app-id = "com.apple.mail";
            run = "move-node-to-workspace 4";
          }
          {
            "if".app-id = "com.apple.Maps";
            run = "move-node-to-workspace 4";
          }
          {
            "if".app-id = "com.spotify.client";
            run = "move-node-to-workspace 6";
          }
          {
            "if".app-id = "net.imput.helium";
            run = "move-node-to-workspace B";
          }
          {
            "if" = {
              app-id = "com.brave.Browser";
              window-title-regex-substring = "Bitwarden";
            };
            run = [
              "layout floating"
              "move-node-to-workspace B"
            ];
          }
          {
            "if".app-id = "com.brave.Browser";
            run = "move-node-to-workspace B";
          }
          {
            "if".app-id = "org.gnu.Emacs";
            run = "move-node-to-workspace E";
          }
          {
            "if".app-id = "Octarine";
            run = "move-node-to-workspace N";
          }
          {
            "if".app-id = "md.obsidian";
            run = "move-node-to-workspace N";
          }
          {
            "if".app-id = "net.kovidgoyal.kitty";
            run = "move-node-to-workspace T";
          }
        ];
    };
  };
  xdg.configFile."aerospace/center-floating.sh" = {
    text = ''
      #!/usr/bin/env bash

      ${lib.getExe' aerospace-scripts "center-floating"} && \
        open -g raycast://script-commands/toast?arguments=Floating%20window%20centered
    '';
    executable = true;
  };
  xdg.configFile."aerospace/move-floating.sh" = {
    text = ''
      #!/usr/bin/env bash

      ${lib.getExe' aerospace-scripts "move-floating"} "$1" "$2" && \
        open -g raycast://script-commands/toast?arguments=Floating%20window%20moved
    '';
    executable = true;
  };
  xdg.configFile."aerospace/resize-floating.sh" = {
    text = ''
      #!/usr/bin/env bash

      ${lib.getExe' aerospace-scripts "resize-floating"} "$1" "$2" && \
        open -g raycast://script-commands/toast?arguments=Floating%20window%20resized
    '';
    executable = true;
  };
}
