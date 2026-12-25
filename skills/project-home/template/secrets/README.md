# Secrets

Encrypted with [age](https://age-encryption.org) to the public keys in `recipients.txt`. Only `.age` files are
committed; the decrypted files sit next to them and are git-ignored. Never print, copy or paste their content
into chat, logs, other files or commits. Refer to a file by its path.

- **Unlock:** `sh secrets/secrets.sh unlock` (another key: `SECRETS_IDENTITY=~/.ssh/<key>` in front).
- **Add or change a secret:** edit the decrypted file here, run `sh secrets/secrets.sh lock`, commit the `.age` file.
- **Add a person or machine:** unlock, add their public key to `recipients.txt`, then lock. GitHub lists a user's
  keys at `https://github.com/<user>.keys`; the user confirms each key before it goes in.
- **Remove one:** same, but delete the key. They can still read old versions in git, so also change the secrets.

## Files

One entry per file: what it gives access to, and how to load it.
