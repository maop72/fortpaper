# FortPaper Recovery Guide

A Linux system with `ssss`, `gpg`, and `unzip` is required. Do
not use online tools to process any of the data.

## 1. Recover the GPG password

Scan, OCR or copy at least <t> Shamir shares from the sheets and
run:

    ssss-combine -t <t>

Where <t> is the number of shares required, typically 3. Enter
the shares exactly as printed on the sheets, including the
initial number and the hyphen. This will return the GPG password.

## 2. Recover the secret

Scan the QR code or copy the encrypted secret from any sheet into
a file named `secret.zip.asc`. The encrypted secret is the same
on all sheets. Run:

    gpg -d secret.zip.asc > secret.zip
    unzip secret.zip

GPG will prompt for the GPG password obtained in the previous
step. 

## 3. Verify

Run:

    sha256sum words.txt
    sha256sum passphrase.txt

Both hashes MUST match those shown on the sheet.

## 4. Restore the wallet

Use `words.txt` and `passphrase.txt` to restore the wallet on a
Trezor or compatible device.
