## Binary cache or the substituters cannot be used

When you correctly installed /etc/nix/nix.conf and /etc/nix/nix.custom.conf by new installer.\
It often ignores substituters and `--accept-flake-config`.\
If then, check the entry of `trusted-settings.json`.\
Remove [~/.local/share/nix/trusted-settings.json](https://github.com/NixOS/nix/issues/9643) and retry.

## Missing parts in nixpkgs and home-manager

Several packages are missing or broken for darwin. Or the x86-64 darwin.\
So you should manually install followings.

- [vscode](https://github.com/kachick/dotfiles/pull/900)
- [zed-editor](https://zed.dev/download) # [Why](https://github.com/kachick/dotfiles/pull/909#issuecomment-2453378874)
- [Ghostty](https://github.com/ghostty-org/ghostty) # [Why](https://github.com/NixOS/nixpkgs/blob/4f8168ff527506f607d0e0f8b210433dc4f6283d/pkgs/by-name/gh/ghostty/package.nix#L196-L197)
- [Alacritty](https://github.com/alacritty/alacritty/releases) - [Avoid macOS check](https://github.com/alacritty/alacritty/issues/4673#issuecomment-771291615) - # [Why](https://github.com/kachick/dotfiles/commit/bde26b9eb5b5be6eef3faa41e1d6319ea6dad1d9)
- [Firefox](https://www.mozilla.org/ja/firefox/all/desktop-release/osx/ja/) # [Marked as bad](https://github.com/NixOS/nixpkgs/blob/8313681497f389430de39bdc5b60e20f4ce1895b/pkgs/applications/networking/browsers/firefox/packages.nix#L23C7-L25)
- [cloudflare-warp](https://developers.cloudflare.com/warp-client/get-started/macos/) # [Not yet supported](https://github.com/NixOS/nixpkgs/blob/8313681497f389430de39bdc5b60e20f4ce1895b/pkgs/tools/networking/cloudflare-warp/default.nix#L103)
- [Karabiner-Elements](https://karabiner-elements.pqrs.org/) # [nixpkgs has that](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/os-specific/darwin/karabiner-elements/default.nix), But a bit old and waiting https://github.com/NixOS/nixpkgs/pull/350045
- [[Tailscale]]
- [Maccy](https://github.com/p0deje/Maccy/releases) # [Why](https://github.com/kachick/dotfiles/pull/913/commits/488f4e0bb1cb3d14729e553b4de4e0cad346d515). It is [merged in upstream](https://github.com/NixOS/nixpkgs/pull/365215), however I want to avoid unstable channel especially for darwin

## Limitations

- I only have x86-64 macbook pro, the suitable macos-15-intel GitHub-hosted runner is much slow.

## Nix(home-manager) installed tools does not appear in launchers

You can find the icon in Launchpad

- https://support.apple.com/ja-jp/guide/mac-help/mh35840/mac
- https://github.com/nix-community/home-manager/issues/1341#issuecomment-1664548870

## Cloudflare WARP makes IPC Error after reboot

[Enable background run](https://community.cloudflare.com/t/warp-macos-beta-ipc-error/213175/34)

## `error: the user '_nixbld1' in the group 'nixbld' does not exist`

See [GH-838](https://github.com/kachick/dotfiles/issues/838)

## Links

- https://github.com/NixOS/nixpkgs/issues/116341
