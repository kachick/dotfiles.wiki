# Nix and home-manager

## Channel

At 2023-06, dprint in nixpkgs-unstable makes segfault.\
So prefer released stable version as follows to avoid these issues

❌ Bad

```console
❯ nix-channel --list
home-manager https://github.com/nix-community/home-manager/archive/master.tar.gz
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```

✅ Good

```console
❯ nix-channel --list
home-manager https://github.com/nix-community/home-manager/archive/release-23.05.tar.gz
nixpkgs https://nixos.org/channels/nixos-23.05
```

Example to add and update channels

```bash
set -euxo pipefail

# List of official channels: https://channels.nixos.org/
# nix-channel --add https://nixos.org/channels/nixos-23.05 nixpkgs
nix-channel --add https://github.com/NixOS/nixpkgs/archive/c4147cd27248a85624f238413818c05c25ff3c0b.tar.gz nixpkgs
# nix-channel --add https://nixos.org/channels/nixpkgs-unstable nixpkgs-unstable
# nix-channel --add https://github.com/nix-community/home-manager/archive/release-23.05.tar.gz home-manager
nix-channel --add https://github.com/nix-community/home-manager/archive/729ab77f9e998e0989fa30140ecc91e738bc0cb1.tar.gz home-manager
nix-channel --update

nix-channel --list
```

## Links

- https://nix-community.github.io/home-manager/index.html
