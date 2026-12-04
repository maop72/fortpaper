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

  A passphrase is an optional additional string combined with the
  mnemonic to derive the wallet's seed. It provides an additional
  layer of protection: the same mnemonic combined with different
  passphrases produces different wallets.

  The same Trezor device can manage multiple wallets: one derived
  from the mnemonic (the list of words) alone, and others derived
  from the same mnemonic combined with different passphrases.

  According to Trezor Suite, it must be composed of uppercase or
  lowercase letters, numbers and special characters.

  Allowed special characters are:

  ! " # $ % & \ ' ( ) * + - . / : ; < = > ? @ [ ] ^ _ ` { | } ~

  FortPaper requires *passphrase.txt* to contain between 32 and
  40 characters.

- A strong GPG password.

  Used to encrypt the *secret* stored in FortPaper sheets.

  The secret is a ZIP file named secret.zip, containing the files
  *words.txt* and *passphrase.txt*.

  Must consist of exactly 64 hexadecimal characters (0-9, A-F).
  Spaces are allowed and ignored.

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
