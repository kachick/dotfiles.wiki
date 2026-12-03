Nix containers

- Official: https://hub.docker.com/r/nixos/nix/
- Mine: https://github.com/kachick/containers

If use official container, it does not enable flakes by default.
So I should remember how to use channels. And it might be old.

```console
> nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable
> nix-channel --update # Ensure the latest
> nix-env --install --attr nixpkgs.pname
```
