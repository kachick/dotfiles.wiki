How to add new remap in NixOS
---

Tested with USB and Bluetooth connected devices.\
Especially for USB, using tools like cyme helps several preparation steps.

1. Connect the device
2. `ls /dev/input/event*` and note the last number. It might be.  
  But make sure like `fd '^event\d+$' --absolute-path /dev/input/ | tee --append /dev/tty | xargs --max-lines=1 udevadm info --attribute-walk | grep -F 'ATTRS{name}'`
3. Kill xremap. Running xremap grabs keyboard events and cannot be checked with `evtest`
4. `evtest -- /dev/input/event17` and input before and after keys. And note them
5. Add entry in `extraHwdb` as https://github.com/kachick/dotfiles/blob/afdab3015f16f122f90e71074c3cb7932a6603c6/nixos/hardware.nix#L11C5-L17
6. Rebuild and reboot. Don't use `sudo systemd-hwdb update && sudo udevadm trigger` except debugging purpose.

Linux
---

* List - https://wiki.archlinux.jp/index.php/%E5%85%A5%E5%8A%9B%E3%83%AA%E3%83%9E%E3%83%83%E3%83%97%E3%83%A6%E3%83%BC%E3%83%86%E3%82%A3%E3%83%AA%E3%83%86%E3%82%A3
* udevadm
  * https://github.com/kachick/dotfiles/pull/786
  * https://wiki.archlinux.jp/index.php/%E3%82%B9%E3%82%AD%E3%83%A3%E3%83%B3%E3%82%B3%E3%83%BC%E3%83%89%E3%82%92%E3%82%AD%E3%83%BC%E3%82%B3%E3%83%BC%E3%83%89%E3%81%AB%E3%83%9E%E3%83%83%E3%83%97
  * https://zenn.dev/tmtms/articles/202109-remap-key
* https://github.com/xremap/nix-flake => https://github.com/kachick/dotfiles/issues/784
* xmodmap => https://github.com/kachick/times_kachick/issues/174
* https://github.com/rvaiya/keyd # https://harenuma.hatenablog.com/entry/2023/12/14/073830
* https://github.com/NixOS/nixpkgs/pull/181361#issuecomment-2018146424
* https://github.com/sezanzeb/input-remapper

Windows
---

* https://github.com/microsoft/PowerToys
* https://github.com/karakaram/alt-ime-ahk


macOS
---

* https://karabiner-elements.pqrs.org/

Cross-Platform
---

* [kmonad](https://github.com/kachick/dotfiles/issues/842) # on macos, actually depends on [Karabiner-DriverKit-VirtualHIDDevice](https://github.com/kmonad/kmonad/blob/751bad81ce48557b3e2c56de36e3c6db906b752a/doc/installation.md?plain=1#L186-L192)
* https://github.com/houmain/keymapper # on macOS, actually depends on [Karabiner-Element's](https://karabiner-elements.pqrs.org/) virtual device driver