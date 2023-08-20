# Windows Terminal

I like `One Half Dark`, and it is a [default schema](https://learn.microsoft.com/ja-jp/windows/terminal/customize-settings/color-schemes).

Just update `defaults` section as below

```json
        "defaults": 
        {
            "colorScheme": "One Half Dark",
            "cursorShape": "bar",
            "font": 
            {
                "face": "PlemolJP Console NF"
            },
            "opacity": 98,
            "useAcrylic": false
        },
```

[Windows Terminal can not set multiple fonts](https://github.com/microsoft/terminal/issues/2664), See [[Fonts]] for further detail.

# Check Ubuntu version

```console
[nix-shell:~/repos/dotfiles]$ lsb_release -a
No LSB modules are available.
Distributor ID: Ubuntu
Description:    Ubuntu 22.04.1 LTS
Release:        22.04
Codename:       jammy
```

# SSH

```console
> ssh-keygen -t ed25519 -C "kachick1@gmail.com"
> clip.exe < ~/.ssh/id_ed25519.pub
```

Paste it into https://github.com/settings/ssh/new

See https://docs.github.com/ja/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account

If you can't find ssh-agent in current process, systemctl may be restarted by manual, I don't know why cannot started by home-manager, this is workaround

```bash
ps -ef | grep ssh
systemctl --user enable --now ssh-agent
ps -ef | grep ssh
```

# Check current git config

```console
> git config --list
user.email=kachick1@gmail.com
user.name=Kenichi Kamiya
...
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


