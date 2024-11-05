Ruby has strong regex engine and fluent syntax. So useful for filter commands.  
However I can't remember the options in this 10+ years. So noted here

### sed

```bash
ruby -i -pe '$_.sub!(/^(history: .+v)\d+\.\d+\.\d+/) { "#{Regexp.last_match[1]}9.9.9" }' path
```

### Regex restrictions

- <https://techracho.bpsinc.jp/hachi8833/2021_10_14/49115>