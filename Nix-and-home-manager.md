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

## How to get sha256 in fetchFromGitHub?

See https://github.com/NixOS/nixpkgs/issues/191128

- ✅ `nix-shell --packages nix-prefetch-git jq --run 'nix-prefetch-git --quiet --rev 3ee95536106c11073d6ff466c1681cde31001383 https://github.com/oh-my-fish/plugin-foreign-env.git | jq .hash'` See https://github.com/kachick/dotfiles/commit/5714968b624ecc2f85cddc37fb0b0a88d094932f#diff-5e6a733ab4e99d5e66793934931a560f3835c1d508fd122e4fdaabf3fe1437f7
- ✅ Assume by `lib.fakeSha256` at first, you can get the hash with an error message
- ❌ `nix-prefetch-url --unpack <~.tar.gz>`

## Links

- https://nix-community.github.io/home-manager/index.html

## How to override 

https://nixos.wiki/wiki/Overlays#Overriding_a_version
https://stackoverflow.com/questions/65970915/how-can-i-override-a-package-source-in-nix