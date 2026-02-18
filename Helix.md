You should remember different keybindings and commands from vim

- <https://docs.helix-editor.com/keymap.html>
- <https://github.com/helix-editor/helix/wiki/FAQ#change-cursor-shape-on-mode-change-bar-cursor-on-insert-mode-block-on-normal-mode-etc>

List mandatory here
---

- `i`, `a` # Insert mode before/after. `I` and `A` are the line versions
- `/` # Search mode. `n` and `N` focus to next and prev match
- `v` # Select mode
- `x` # Select current line. `xx` and `2x` means same.
- `s` # After selected, `s` matches multiple as find
- `w`, `e`, `b` # Select and move around current words
- `g d` # Goto Definition. Usable since [enabling LSP](https://github.com/kachick/dotfiles/pull/745)
- `g n`, `g p`: Goto mode of bn, bp (buffer move)
- `y`, `p` # Copy(Yank) and Paste. `Space y` `Space p` will copy to clipboard
- `u` # undo, and `U` means redo vice versa  
- `d` # Cut(Not only for Delete, override yanked) current selection. `c` will be insert mode after deletion
- `Ctrl+w` # Window mode, `v` - vsplit, `s` - hsplit, `q` - close the window # Not "pane"
- `Ctrl+c` # [Comment-in/out toggle](https://github.com/kachick/dotfiles/commit/6a40c1916c34cb15665308060ed09d16ced1b32c)
- `C(Shift+c)` # Multiple cursors. Make 1 cursor again with **`,`**. Use this feature if you want `矩形選択`
- `3x Alt-s &` # Align table in the selected 3 lines (& is the align, but require Alt-s for multi cursors) 

Search
---

- `Space + f` - fzf like filename picker
- `Space + /` - ripgrep like global search
- `Space + '` - Previous picker

Movement
---

`g` is the prefix and displays helper window.   
 
- gNg # go to the Nth line
- gg # Start of file # Same as g1g
- ge # end of file
- gh # head of line
- gl # end of line

Home/End key works like gh and gl, it is better because of working in both NORMAL and INSERT mode.

Bulk Edit
---

https://github.com/kachick/dotfiles/commit/c7121ac6526d0a3e7d637fad2628aa3cc98cb91a

Don't
---

- [Select always be yank](https://github.com/helix-editor/helix/discussions/6351#discussioncomment-5350905) 

Restrictions
---

- [No terminal](https://github.com/helix-editor/helix/issues/1976)