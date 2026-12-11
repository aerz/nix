> A hearthstone for my systems, written in Nix.

I use this repository as a common base for configuring my systems with Nix.
[Home Manager](docs/design.md#shared-configuration-and-hosts) provides the
shared user configuration. Each host adds its own system configuration, with
[nix-darwin and nix-homebrew](docs/design.md#nix-macos-and-homebrew) for macOS.

## Getting started

For a new macOS setup, follow the
[macOS installation guide](docs/installation-mac.md). The
[documentation](docs/README.md) covers the design and custom modules.

To use this repository as a base:

1. Add your host under [hosts/](hosts/) and declare it in
   [flake.nix](flake.nix).
2. Set your username, home directory, and [Git identity](home/git.nix) in
   the host and home configuration.
3. Select the programs in [home/default.nix](home/default.nix) and adapt
   platform-specific imports and paths.

For Linux, use a NixOS or standalone Home Manager output; the current build
and switch tasks target nix-darwin.

To reuse one piece, copy its module or overlay with the scripts and flake
inputs that it needs.

## Structure

Each host selects its system modules and imports the shared user
configuration from [home/default.nix](home/default.nix); that file selects
the programs. [overlays/default.nix](overlays/default.nix) selects the
active overlays.

```text
.
├── flake.nix          # Homebrew and taps pinned separately
├── flake.lock
├── hosts/
│   └── alterac/       # macOS (aarch64-darwin)
├── home/              # shared Home Manager configuration
├── modules/           # custom system and Home Manager modules
│   ├── darwin/
│   └── home-manager/darwin/
├── overlays/          # local package overlays
├── docs/
└── justfile           # build, switch, and update tasks
```

## Modules

Most programs use standard Home Manager modules selected in
`home/default.nix`. Custom modules cover only the cases where stock tools
fall short:

- [VS Code](docs/modules/vscode.md) — profiles kept in Nix and copied
  writable; rebuilds restore declared values and drop undeclared
  extensions.
- [Raycast](docs/modules/raycast.md) — a custom Home Manager module copies
  scripts on activation because Raycast ignores symbolic links.
- [AeroSpace](docs/modules/aerospace.md) — Swift scripts center, move, and
  resize floating windows, which AeroSpace deprioritizes; they require
  Accessibility permission.
- [Emacs Plus](docs/modules/emacs.md) — activation tests the executable and
  rebuilds from source if a Homebrew update breaks loading, then copies the
  bundles into `/Applications`.
- [Power management](modules/darwin/power-management.nix) — sleep-related
  `pmset` settings are reapplied on rebuild; disabling the module does not
  undo them.

## Overlays

Local overlays cover packages that nixpkgs lacks or does not ship:

- [Octarine CLI](docs/maintenance.md#octarine-cli) — the vendor's prebuilt
  `aarch64-darwin` binary packaged in a local overlay, because nixpkgs and
  Homebrew only provide the desktop app.
- [VS Code extensions](docs/modules/vscode.md#extension-sources) — selected
  from nixpkgs or `nix4vscode` by identifier; a local overlay, with a Fish
  helper to generate version, platform, and hash, covers extensions or
  versions that nixpkgs lacks.

## Commands

| Command | Action |
| --- | --- |
| `just` | Update dependencies, then build and switch. |
| `just build alterac` | Build without switching. |
| `just trace alterac` | Build with `--show-trace`. |
| `just switch` | Build and switch. |
| `just rollback` | Activate the previous system generation. |
| `just update` | Update dependencies in `flake.lock`. |
| `just update-sources` | Update fetched source revisions and hashes. |
| `just update-octarine` | Update the pinned Octarine CLI version and hash. |
| `just clean` | Run `nix flake check --no-build`. |
| `just gc` | Delete old generations and optimize the Nix store. |
| `just repair` | Inspect the Nix store and attempt repairs. |

In the [justfile](justfile), `build` and `trace` default to the current host
when no host is given. See [maintenance](docs/maintenance.md) for source
pins, activation behavior, and recovery.
