Latest 4.9.7 and Windows 11 24H2 has some problems. You should some manually adjustment.

- https://github.com/quickemu-project/quickemu/issues/1475#issuecomment-2629192260
- https://github.com/quickemu-project/quickemu/issues/927#issuecomment-2077244429

```bash
quickget windows 11 'Japanese'
# comment out fixed_iso line
hx windows-11-Japanese.conf
quickemu --vm windows-11-Japanese.conf --extra_args '--drive media=cdrom,index=3,file=windows-11-Japanese/virtio-win.iso'
```

However there is no drive, you should load driver from `viostor`
