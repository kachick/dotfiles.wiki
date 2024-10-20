## Missing parts in Nix and home-manager

Several packages are missing or broken for darwin. Or the x86-64 darwin.\
So you should manually install followings.

- [vscode](https://code.visualstudio.com/download)
- [zed-editor](https://zed.dev/download) # Waiting https://github.com/NixOS/nixpkgs/pull/329653 for use via nix
- [podman-desktop](https://podman-desktop.io/downloads) # https://github.com/kachick/dotfiles/issues/862
- [Firefox](https://www.mozilla.org/ja/firefox/all/desktop-release/osx/ja/)
- [cloudflare-warp](https://developers.cloudflare.com/warp-client/get-started/macos/)
- [Clipy](https://github.com/Clipy/Clipy/releases) # No longer updated, See https://github.com/kachick/dotfiles/issues/863
- [Karabiner-Elements](https://karabiner-elements.pqrs.org/) # [nixpkgs has that](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/os-specific/darwin/karabiner-elements/default.nix), I didn't consider to be replaced

## Limitations

- I only have x86-64 macbook pro, it is much slow in GitHub action macos-13 runner.\
  So preferring macos-15 Apple Silicon runner in several place...

## Nix(home-manager) installed tools does not appear in lunchers

You can find the icon in Launchpad

- https://support.apple.com/ja-jp/guide/mac-help/mh35840/mac
- https://github.com/nix-community/home-manager/issues/1341#issuecomment-1664548870

## Cloudflare WARP makes IPC Error after reboot

[Enable background run](https://community.cloudflare.com/t/warp-macos-beta-ipc-error/213175/34)

## `error: the user '_nixbld1' in the group 'nixbld' does not exist`

See [GH-838](https://github.com/kachick/dotfiles/issues/838)