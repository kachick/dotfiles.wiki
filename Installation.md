Not yet summarized to one-liner, actual steps on WSL2 are below

```bash
# Ensure systemd is enabled if you on WSL2
vim /etc/wsl.conf
# If enabled systemd, prefer multiuser nix installation
sh <(curl -L https://nixos.org/nix/install) --daemon
# Restart shell session
bash

# Setup working directory
mkdir -p repos
cd repos
git clone https://github.com/kachick/dotfiles.git
cd dotfiles

# https://discourse.nixos.org/t/error-experimental-nix-feature-nix-command-is-disabled/18089/3
nix --extra-experimental-features nix-command --extra-experimental-features flakes develop
makers build
./dist/add_nix_channels
nix-shell '<home-manager>' -A install
makers apply
```

Restore shell histories from anywhere