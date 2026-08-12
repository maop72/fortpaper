# FortPaper

FortPaper is a paper-based distributed backup system for
self-custodial Bitcoin wallets.

It encrypts a Bitcoin wallet backup and distributes the
encryption password using Shamir Secret Sharing, generating `n`
PDF sheets. With a `t-of-n` configuration, any `t` of these
sheets are sufficient to recover the backup.

Example sheets:

- [sheet_example_front](sheet_example_front.png)

- [sheet_example_back](sheet_example_back.png)

See [`docs/fortpaper.md`](docs/fortpaper.md) for the complete
specification.

## Basic backup generation

FortPaper requires Linux, Python 3, GnuPG, `ssss`, `qrencode` and
Inkscape.

Prepare:

- `words.txt`

  The 24-word BIP-39 mnemonic, one word per line.

  You can use your hardware wallet's seed generator, or generate
  the mnemonic independently using a tool such as
  <https://github.com/maop72/artisan-random>

- `passphrase.txt`

  The BIP-39 passphrase.

- A strong GPG password.

Optionally:

- `other_text.md`

  You can include any additional text you want, such as an
  estimated expiry date if you plan to renew the wallet from time
  to time.

Use provided examples as reference:

- words_example.txt
- passphrase_example.txt
- gpg_password_example.txt

Then run:

``` bash
python3 fortpaper.py
```

## Basic backup restauration

See [`recovery_guide`](recovery_guide.md).
