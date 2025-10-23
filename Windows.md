## Detected my tool as malware by Microsoft Defender, and I think it is a false positive alert.

First, check it with https://www.virustotal.com/gui/home/upload.  
The CLI is https://github.com/VirusTotal/vt-cli

And you still think it is a false-positive detection, report it in https://www.microsoft.com/en-us/wdsi/filesubmission.  
You can track the result in https://www.microsoft.com/en-us/wdsi/submissionhistory.

Checking with actual Microsoft Defender in GitHub Action is a hard task. See GH-442, GH-443, GH-851 for detail.

## WinGet

### Daily updates

```pwsh
winget update --all --accept-package-agreements --accept-source-agreements
```

### How to avoid winget for several packages?

I often intentionally avoid to use winget for some packages.

For example `Cloudflare.Warp`.

- https://github.com/kachick/dotfiles/commit/3c253ff19c5f7caaf5ec421f78b246d2d1999cda
- https://github.com/microsoft/winget-pkgs/pull/231884#discussion_r1969248410
- https://github.com/microsoft/winget-pkgs/pull/236466#discussion_r1988357454

However just uninstalling from winget-cli does not completely avoid it, it still appears in `winget update` even if installed without winget

```console
> winget update --all
名前            ID              バージョン 利用可能     ソース
--------------------------------------------------------------
Cloudflare WARP Cloudflare.Warp 25.1.861.0 2025.1.861.0 winget
1 アップグレードを利用できます。
```

If then, I should avoid for each package with `pin` subcommand

```console
> winget pin add Cloudflare.Warp
> winget update --all
入力条件に一致するインストール済みのパッケージが見つかりませんでした。
1 個のパッケージには、アップグレードを止めるピンがあります。'winget pin' コマンドを使用してピンを表示および編集します。--include-pinned 引数を使用すると、より多くの結果が表示される場合があります。
11 個のパッケージのバージョン番号を判別できません。すべての結果を表示するには、--include-unknown を使用してください。
```

### How to export winget list?

```pwsh
winget export --include-versions --output "\\wsl.localhost\Ubuntu-24.04\home\kachick\repos\github.com\kachick\dotfiles\windows\winget\winget-pkgs-$(Get-Date -UFormat '%F')-raw.json"
```

It may be better to remove some packages, this list may include other packages out of winget-pkgs.

### Which programs excluded winget-pkgs are needed?

- <https://github.com/yuru7/PlemolJP>
- <https://www.realforce.co.jp/support/download/>
- <https://www.kensington.com/ja-jp/software/kensingtonworks/#download> # [winget cannot support v3.1.8+](https://github.com/microsoft/winget-pkgs/pull/136817)
- <https://www.kioxia.com/ja-jp/personal/software/ssd-utility.html>
