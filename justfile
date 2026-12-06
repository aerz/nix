default: update switch

hostname := `hostname | cut -d "." -f 1`

[macos]
build target_host=hostname flags="":
    nix build ".#darwinConfigurations.{{ target_host }}.system" {{ flags }}

[macos]
trace target_host=hostname: (build target_host "--show-trace")

[macos]
switch: (build hostname)
    sudo darwin-rebuild switch --flake ".#{{ hostname }}"

[macos]
rollback:
    sudo darwin-rebuild switch --rollback --flake ".#{{ hostname }}"

update:
    sudo nix flake update

update-sources:
    fd -e nix -x update-nix-fetchgit -v

update-octarine:
    #!/usr/bin/env bash
    set -euo pipefail
    version=$(curl -fsSL https://octarine.app/releases/cli/latest.txt | tr -d '[:space:]')
    url="https://octarine.app/releases/cli/${version}/octarine-cli-v${version}-aarch64-apple-darwin.tar.gz"
    hash=$(nix store prefetch-file --hash-type sha256 --json "$url" | jq -r .hash)
    sed -i '' -E \
      -e "s|version = \"[^\"]+\";|version = \"${version}\";|" \
      -e "s|hash = \"[^\"]+\";|hash = \"${hash}\";|" \
      overlays/octarine-cli.nix
    printf 'octarine-cli %s\n%s\n' "$version" "$hash"

clean:
    nix flake check --no-build

gc:
    sudo nix-collect-garbage -d
    sudo nix store optimise --verbose

repair:
    sudo nix store verify --all --repair
