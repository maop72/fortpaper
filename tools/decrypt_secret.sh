#!/bin/bash
gpg -d encrypted_secret.txt > secret.zip
unzip secret.zip
sha256sum mnemonic.txt
sha256sum passphrase.txt
