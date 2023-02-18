* How to change shell

```console
> sudo vim /etc/shells
> less /etc/shells
# /etc/shells: valid login shells
/bin/sh
/bin/bash
/usr/bin/bash
/bin/rbash
/usr/bin/rbash
/bin/dash
/usr/bin/dash
/usr/bin/tmux
/usr/bin/screen
/usr/bin/sh
/home/kachick/.nix-profile/bin/bash
/home/kachick/.nix-profile/bin/zsh

> chsh -s /home/kachick/.nix-profile/bin/zsh kachick
```

* When login shell has been broken and you are using WSL2, `wsl --user root`