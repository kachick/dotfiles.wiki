Also See [GH-573](https://github.com/kachick/dotfiles/issues/573) and the [PR](https://github.com/kachick/dotfiles/pull/898)

You should check [WARP tunnel](https://github.com/kachick/dotfiles/wiki/Cloudflare-WARP) before `tailscale up`

And visit <https://tailscale.com/kb/1063/install-nixos> to check official instruction

You can also check the status with `tailscale status` or visiting to <https://login.tailscale.com/admin/machines>

[They doesn't recommend OSS version for macOS](https://tailscale.com/kb/1065/macos-variants), use standalone or AppStore version. (Nevertheless, The macOS setup was not easy...)

## Installation

[Automated in NixOS](https://github.com/kachick/dotfiles/pull/898). Not in [WSL2](https://tailscale.com/kb/1295/install-windows-wsl2#to-uninstall).

Tailscale requires root operations and systemd entry. So prefer official installer rather than nixpkgs version in Ubuntu.

```bash
curl -fsSL https://tailscale.com/install.sh | sh
sudo tailscale up
```

## SSH

`tailscale ssh the_host` and `ssh the_host.tailscale.example.net` mighte be blocked with `unix_listener: path ... too long for Unix domain socket`. Even if [adjusted the controlPath](https://github.com/kachick/dotfiles/commit/e35ad267ce94de35fa9e6dda65334f8e44fb59a6#diff-ee624d00c6383a42a350bbd5123c99fd81fe92ce138f709a56e4365f667fbd7cR61-R65).
If then, use IP address for it.

```bash
touch ~/.ssh/known_hosts.local
ssh-keyscan the_ip >> ~/.ssh/known_hosts.local
ssh the_ip
```
