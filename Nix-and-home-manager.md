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

## Links

- https://nix-community.github.io/home-manager/index.html
