How to blame large file

```bash
cdrepo nixpkgs
git checkout 6af099e
git blame -L 5021,5028 pkgs/desktops/gnome/extensions/extensions.json
```
