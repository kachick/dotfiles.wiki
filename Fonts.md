I know you love using lots of different fonts. But start from small.

- TL; DR
  - `PlemolJP Console NF`
    - Pros
      - It covers both Japanese and Nerd fonts in one font.
      - 2:1 width for English and Japanese.
      - I like slashed zero style, and IBM plex series can enable it by using `"editor.fontLigatures": "'zero'`.
      - The based IBM Plex Mono and JP have gentle typeface for me.
    - Cons
      - It will not fit for web fonts. Especially Google Fonts does not distribute it.
- How to find?
  - https://www.programmingfonts.org/
- Favorite
  1. `Inconsolata`
  1. `M PLUS 1 Code`
  1. IBM Plex Mono
  1. IBM Plex JP
- Common
  1. `源ノ角ゴシック Code JP` # Most definitions, so useful for fallback
- Terminal
  1. `PlemolJP Console NFJ` (It includes Japanese and <https://www.nerdfonts.com/>, it is useful because of [Windows Terminal can not set multiple fonts](https://github.com/microsoft/terminal/issues/2664))

In some fonts, `"editor.fontLigatures": "'zero'"` toggles the slashed zero or not. In IBM Plex family, it makes slashed zero. Inconsolata makes non slashed zero.

<detail><summary>How to get `Source Han Code JP` - `源ノ角ゴシック Code JP`</summary>

1. https://github.com/adobe-fonts/source-code-pro/releases/latest
1. Donwload and unarchive `OTF-` file
1. Execute `SourceCodePro-Regular.otf`
1. Click `Install` button
   </detail>

## Bitmap fonts

- https://github.com/NixOS/nixpkgs/pull/210205
- https://github.com/NixOS/nixpkgs/pull/222236
- https://github.com/NixOS/nixpkgs/blob/d59e35adb19947a7584738398928a6d9f5755a23/nixos/modules/config/console.nix#L53-L68
