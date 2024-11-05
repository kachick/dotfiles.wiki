Ruby has strong regex engine and fluent syntax. So useful for filter commands.  
However I can't remember the options in this 10+ years. So noted here

### sed

```bash
ruby -i -pe '$_.gsub!("1.0.0", "9.9.9")' path
```