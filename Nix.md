# Nix

## Builders

https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/build-support/trivial-builders/default.nix

## How to get sha256 in fetchFromGitHub?

See https://github.com/NixOS/nixpkgs/issues/191128

- ✅ `nix-shell --packages nix-prefetch-git jq --run 'nix-prefetch-git --quiet --rev 3ee95536106c11073d6ff466c1681cde31001383 https://github.com/oh-my-fish/plugin-foreign-env.git | jq .hash'` See https://github.com/kachick/dotfiles/commit/5714968b624ecc2f85cddc37fb0b0a88d094932f#diff-5e6a733ab4e99d5e66793934931a560f3835c1d508fd122e4fdaabf3fe1437f7
- ✅ Assume by `lib.fakeSha256` at first, you can get the hash with an error message
- ❌ `nix-prefetch-url --unpack <~.tar.gz>`


## How to override 

https://nixos.wiki/wiki/Overlays#Overriding_a_version
https://stackoverflow.com/questions/65970915/how-can-i-override-a-package-source-in-nix