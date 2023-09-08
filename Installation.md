Go to [README](https://github.com/kachick/dotfiles/blob/main/README.md) for latest steps

<details>
<summary>Following information are old one, just keeping as a history</summary>

## Install Nix

Check latest installation steps of [Nix](https://nixos.org/) package manager, last my experience is below

```bash
# Make sure systemd is enabled if you on WSL2
vim /etc/wsl.conf
# If systemd is enabled, prefer multiuser nix installation
sh <(curl -L https://nixos.org/nix/install) --daemon
# Restart shell session
bash
```

Using [another installer](https://determinate.systems/posts/determinate-nix-installer) as [CI](https://github.com/kachick/dotfiles/blob/95c86c3710076cfec00b4f006ce493eca40ce36b/.github/workflows/ci-home.yml#L35) may be better, but I didn't try

## Setup working directory

```bash
mkdir -p repos
cd repos
git clone https://github.com/kachick/dotfiles.git
cd dotfiles
```

## Install home-manager and dotfiles

Check latest installation steps of [home-manager](https://github.com/nix-community/home-manager), last my experience is below

```bash
# https://discourse.nixos.org/t/error-experimental-nix-feature-nix-command-is-disabled/18089/3
nix --extra-experimental-features nix-command --extra-experimental-features flakes develop
makers setup
./dist/add_nix_channels
nix-shell '<home-manager>' -A install
makers apply
```

## Complete working directory setups and switch login shell

```bash
z dotfiles
direnv allow
git remote set-url origin git@github.com:kachick/dotfiles.git
makers enable_login_shells
chsh -s /home/kachick/.nix-profile/bin/zsh "$(whoami)"
```

Restore shell histories from anywhere

</details>

