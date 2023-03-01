# SSH

```console
> ssh-keygen
> clip.exe < ~/.ssh/id_rsa.pub
```

Paste it into https://github.com/settings/ssh/new

See https://docs.github.com/ja/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account

# Check Ubuntu version

```console
[nix-shell:~/repos/dotfiles]$ lsb_release -a
No LSB modules are available.
Distributor ID: Ubuntu
Description:    Ubuntu 22.04.1 LTS
Release:        22.04
Codename:       jammy
```

# home-manager

Activation script failed when generating lockfiles

Might be related to https://github.com/nix-community/home-manager/issues/2325#issuecomment-976192660

```
[nix-shell:~/repos/dotfiles]$ nix-shell '<home-manager>' -A install
Starting Home Manager activation
error: opening lock file '/nix/var/nix/profiles/per-user/kachick/home-manager.lock': No such file or directory
Uh oh, the installation failed! Please create an issue at

    https://github.com/nix-community/home-manager/issues

if the error seems to be the fault of Home Manager.

[nix-shell:~/repos/dotfiles]$ ls /nix/var/nix/profiles/per-user/kachick
ls: cannot access '/nix/var/nix/profiles/per-user/kachick': No such file or directory

[nix-shell:~/repos/dotfiles]$ mkdir -p /nix/var/nix/profiles/per-user/kachick

[nix-shell:~/repos/dotfiles]$ nix-shell '<home-manager>' -A install

Creating initial Home Manager generation...

/nix/store/0izncpf09r2kyzr34i6kp3zbly8wrvc7-home-manager-generation
Starting Home Manager activation
Creating profile generation 1
ln: failed to create symbolic link '/nix/var/nix/gcroots/per-user/kachick/current-home': No such file or directory
Uh oh, the installation failed! Please create an issue at

    https://github.com/nix-community/home-manager/issues

if the error seems to be the fault of Home Manager.

[nix-shell:~/repos/dotfiles]$ ls /nix/var/nix/gcroots/per-user/kachick/
ls: cannot access '/nix/var/nix/gcroots/per-user/kachick/': No such file or directory

[nix-shell:~/repos/dotfiles]$ mkdir -p /nix/var/nix/gcroots/per-user/kachick

[nix-shell:~/repos/dotfiles]$ nix-shell '<home-manager>' -A install

Creating initial Home Manager generation...

/nix/store/0izncpf09r2kyzr34i6kp3zbly8wrvc7-home-manager-generation
Starting Home Manager activation
User systemd daemon not running. Skipping reload.

There are 84 unread and relevant news items.
Read them by running the command "home-manager news".

All done! The home-manager tool should now be installed and you can edit

    /home/kachick/.config/nixpkgs/home.nix

to configure Home Manager. Run 'man home-configuration.nix' to
see all available options.
```

# Check current git config

```console
> git config --list
user.email=kachick1@gmail.com
user.name=Kenichi Kamiya
...
```

# Font

I know you love using lots of different fonts. But start small, use `Source Code Pro` first.

Install windows side

1. https://github.com/adobe-fonts/source-code-pro/releases/latest
1. Donwload and unarchive `OTF-` file
1. Execute `SourceCodePro-Regular.otf`
1. Click `Install` button

# Windows Terminal

Insert this schema into the settings.json

```json
    {
      "background": "#0C0C0C",
      "black": "#0C0C0C",
      "blue": "#4C99D3",
      "brightBlack": "#585A58",
      "brightBlue": "#729FCF",
      "brightCyan": "#76BBCA",
      "brightGreen": "#767E2B",
      "brightPurple": "#5F4190",
      "brightRed": "#D18EA6",
      "brightWhite": "#B1B5AE",
      "brightYellow": "#77592E",
      "cursorColor": "#FACDF8",
      "cyan": "#389AAC",
      "foreground": "#D3D7CF",
      "green": "#7BB75B",
      "name": "kachick",
      "purple": "#A57FC4",
      "red": "#CE3E60",
      "selectionBackground": "#FAAFD4",
      "white": "#F9FAF6",
      "yellow": "#E8B32A"
    }
```

And enable as below

```json
    "defaults": {
      "colorScheme": "kachick",
      "cursorShape": "bar",
      "font": {
        "face": "Source Code Pro"
      },
      "opacity": 90,
      "useAcrylic": false
    },
```