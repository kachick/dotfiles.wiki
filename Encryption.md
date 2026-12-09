## Create vault

```bash
# Create a passphrase-protected post-quantum age identity and its recipient file
age-keygen -pq | age --passphrase --armor > "$PASSAGE_IDENTITIES_FILE"
age --decrypt "$PASSAGE_IDENTITIES_FILE" | age-keygen -y > "$PASSAGE_RECIPIENTS_FILE"

mkdir -p "$PASSAGE_DIR"
passage git init

# Enter a single line only; rclone and gurk run passage directly without a shell
passage insert rclone/password
passage insert gurk-rs/passphrase

# Store recovery copies of the shared Git signing key and rclone config
# (SSH login keys such as id_mldsa44_ed25519 are generated per machine instead of shared)
<~/.ssh/id_ecdsa_p384_signing passage insert --multiline ssh/id_ecdsa_p384_signing
<"$(rclone config file | tail -1)" passage insert --multiline rclone/config

# Confirm every vault file uses post-quantum encryption ("postquantum": "yes")
find "$PASSAGE_DIR" -name '*.age' -exec age-inspect {} \;
```

## Restore

```bash
# Clone the passage store and place the encrypted age identity file
git clone 'https://private.example.org/passage-store.git' "$PASSAGE_DIR"
hx "$PASSAGE_IDENTITIES_FILE" # Make sure the editor does not keep backup files

# Restore the shared Git signing key (generate a new SSH login key per machine with `ssh-keygen -t mldsa44-ed25519`)
passage show ssh/id_ecdsa_p384_signing > ~/.ssh/id_ecdsa_p384_signing
chmod 400 ~/.ssh/id_ecdsa_p384_signing
ssh-add ~/.ssh/id_ecdsa_p384_signing

# Restore rclone config
rclone config touch
passage show rclone/config > "$(rclone config file | tail -1)"
```

On temporary machines, remove the local vault after finishing:

```bash
# Do not rely on `shred --remove` or `srm` on SSDs. Use LUKS or OS disk encryption instead.
rm -rf "$PASSAGE_DIR"
rm "$PASSAGE_IDENTITIES_FILE"
```

## Daily operation

- **Git commit signing**: `ssh-keygen -Y sign` does not read `~/.ssh/config`, so `AddKeysToAgent` does not load the signing key on its own. After a reboot or when the 7-day `ssh-agent` TTL expires, run:

  ```bash
  ssh-add ~/.ssh/id_ecdsa_p384_signing
  ```

- **Post-quantum enforcement**: `AGE_PQC_REQUIRED` controls whether `age` rejects legacy non-PQC keys (`ALLOW_ONLY_DECRYPT` allows decrypting old `.age` files during migration; `YES` requires post-quantum recipients for both encryption and decryption). `AGE_PQC_WARNINGS=VERBOSE` prints warnings whenever a non-PQC recipient is used.
