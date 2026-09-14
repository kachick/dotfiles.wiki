## Troubleshooting

### `NoEnrolledPrints` / `Error deserializing data`

Authentication fails even if `fprintd-list "$USER"` reports enrolled prints:

```console
$ fprintd-verify "$USER"
Using device /net/reactivated/Fprint/Device/0
Listing enrolled fingers:
 - #0: right-index-finger
VerifyStart failed: GDBus.Error:net.reactivated.Fprint.Error.NoEnrolledPrints: No such print 7
```

`journalctl -u fprintd.service` logs:

```text
Error deserializing data: Data could not be parsed
```

#### Cause

`fprintd-list` only checks file existence under `/var/lib/fprint/<user>/`. Verification deserializes the stored data with `fp_print_deserialize()`.
If the data was corrupted (e.g. after daemon crashes) or format became incompatible after updates, verification fails with `NoEnrolledPrints`.

#### Fix

Re-enroll the fingerprint:

```bash
fprintd-delete "$USER"
fprintd-enroll -f right-index-finger "$USER"
fprintd-verify "$USER"
```
