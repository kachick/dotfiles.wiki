## Create vault

```bash
# 1. Generate hardware key stubs (answer "yes" to separate identity to get native age1pq1... recipients)
#    Repeat for each YubiKey and store the AGE-PLUGIN-FIDO2-HMAC-... stubs in $PASSAGE_IDENTITIES_FILE (chmod 600).
age-plugin-fido2-hmac --generate

# 2. Generate an offline software recovery key and keep it outside the main machine
age-keygen -pq | age --passphrase --armor > /tmp/offline-recovery.age
age --decrypt /tmp/offline-recovery.age | age-keygen -y

# 3. List all native age1pq1... recipients (each YubiKey plus the offline recovery key)
mkdir -p "$PASSAGE_DIR"
$EDITOR "$PASSAGE_RECIPIENTS_FILE"
passage git init

# 4. Store secrets (enter a single line for rclone/password and gurk-rs/passphrase;
#    rclone and gurk run passage directly without a shell)
passage insert rclone/password
passage insert gurk-rs/passphrase
<"$(rclone config file | tail -1)" passage insert --multiline rclone/config

# 5. Confirm every vault file uses post-quantum encryption ("postquantum": "yes")
find "$PASSAGE_DIR" -path '*/.git' -prune -o -name '*.age' -exec age-inspect {} \;
```

## Restore

### Normal machine setup (with YubiKey)

```bash
# Clone the passage store and place the hardware key stubs (not raw secret keys)
git clone 'https://private.example.org/passage-store.git' "$PASSAGE_DIR"
install -m 600 /dev/null "$PASSAGE_IDENTITIES_FILE"
hx "$PASSAGE_IDENTITIES_FILE"

# Load YubiKey PIV slot 9c signing key into ssh-agent
# (Generate a new SSH login key per machine with `ssh-keygen -t mldsa44-ed25519`)
ssh-add-yubikey

# Restore rclone config
rclone config touch
passage show rclone/config > "$(rclone config file | tail -1)"
```

### Offline recovery (if all YubiKeys are lost)

```bash
# Decrypt directly with the offline software recovery key
PASSAGE_IDENTITIES_FILE="/path/to/offline-recovery.age" passage show rclone/password

# After preparing replacement YubiKeys, update $PASSAGE_RECIPIENTS_FILE and re-encrypt the store
PASSAGE_IDENTITIES_FILE="/path/to/offline-recovery.age" passage reencrypt
```

On temporary machines, remove the local vault after finishing:

```bash
# Do not rely on `shred --remove` or `srm` on SSDs. Use LUKS or OS disk encryption instead.
rm -rf "$PASSAGE_DIR"
rm "$PASSAGE_IDENTITIES_FILE"
```

## Daily operation

- **Git commit signing (YubiKey PIV slot `9c`, NIST P-384)**: `ssh-keygen -Y sign` uses `ssh-agent` with `libykcs11.so`. After a reboot, sleep/resume, or YubiKey replug, reload the PIV key with:

  ```bash
  ssh-add-yubikey
  ```

  This runs `ssh-add -e` and `ssh-add -s` against `~/.local/share/pkcs11/libykcs11.so`. With `--pin-policy ONCE` and `--touch-policy CACHED`, the PIV PIN is asked once per load and touches are cached for 15 seconds. To sign temporarily with a backup hardware key whose public key differs from the host default, pass `-c user.signingkey="key::<PUBLIC_KEY>"` to `git commit`.

- **Standalone high-security files**: `age-plugin-fido2prf` is also installed for standalone files or browser WebAuthn interop where keeping the file key symmetric per file (never unfolding a master identity in host RAM) matters more than touch-free multi-recipient encryption.

- **Post-quantum enforcement**: `AGE_PQC_REQUIRED` controls whether `age` rejects legacy non-PQC keys (`ALLOW_ONLY_DECRYPT` allows decrypting old `.age` files during migration; `YES` requires post-quantum recipients for both encryption and decryption). `AGE_PQC_WARNINGS=VERBOSE` prints warnings whenever a non-PQC recipient is used.
