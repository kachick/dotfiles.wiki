## How to display login dialog from VT?

https://www.reddit.com/r/NixOS/comments/15xd5r5/comment/jx5jpvg/

```console
systemctl restart display-manager
```

## How to open Nautilus with current directory?

`explorer.exe .` => `xdg-open .`

ref: https://askubuntu.com/questions/226755/how-to-open-nautilus-at-current-command-line-directory

## How to persist the config?

Basically it should be done by `gsettings set`. And you can get the key and value by `dconf watch /` while changing in UI.  
However some options don't appear in dconf. I don't know the entire list. At least battery related options are the one.

![Screenshot From 2025-06-26 13-53-26](https://github.com/user-attachments/assets/1040aace-f87a-4a23-b41c-4208b0af9150)

This can be shown in `powerprofilesctl`

```console
> powerprofilesctl
  performance:
    CpuDriver:  amd_pstate
    PlatformDriver:     platform_profile
    Degraded:   no

* balanced:
    CpuDriver:  amd_pstate
    PlatformDriver:     platform_profile

  power-saver:
    CpuDriver:  amd_pstate
```

## How to determine the icon lookup?

https://specifications.freedesktop.org/icon-theme-spec/latest/#icon_lookup