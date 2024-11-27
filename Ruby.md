# In Nix

In Ubuntu + Nix

For example https://github.com/licensee/licensee
It requires native extension rugged. These depending C extensions are an annoy issue for using Ruby. See https://github.com/licensee/licensee/issues/66
On the other hand, nixpkgs having licensee as a package. However it is not the latest.
licensee provides Dockerfile, however it is annoy to load and run for local files.

So...How?

```console
> nix-shell --packages ruby_3_3.gems.rugged --command zsh
> gem install licensee
...
WARNING:  You don't have /home/kachick/.local/share/gem/ruby/3.3.0/bin in your PATH,
          gem executables (licensee) will not run.
> /home/kachick/.local/share/gem/ruby/3.3.0/bin/licensee version
9.18.0
```

Do not giveup for against the PATH missing warning, binary is there. You can use with absolute path

# one‐liner

Ruby has strong regex engine and fluent syntax. So useful for filter commands.  
However I can't remember the options in this 10+ years. So noted here

### sed

```bash
ruby -i -pe '$_.sub!(/^(history: .+v)\d+\.\d+\.\d+/) { "#{Regexp.last_match[1]}9.9.9" }' path
```

### Regex restrictions

- <https://techracho.bpsinc.jp/hachi8833/2021_10_14/49115>