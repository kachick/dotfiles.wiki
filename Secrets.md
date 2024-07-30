1. Restore GPG secret from STDIN

   ```bash
   gpg --import
   ```

1. Restore SSH secret from STDIN

   ```bash
   touch ~/.ssh/id_ed25519 && chmod 400 ~/.ssh/id_ed25519
   micro ~/.ssh/id_ed25519
   ```

1. Restore encrypted rclone.conf from STDIN

   ```bash
   rclone config touch
   micro "$(rclone config file | tail -1)"
   ```

1. Restore shell history

   [Work in Progress](https://github.com/kachick/dotfiles/pull/266)