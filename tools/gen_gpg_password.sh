#!/bin/bash
# Generates a 256-bit GPG password as uppercase hexadecimal,
# grouped in blocks of eight characters.
openssl rand -hex 32 | tr '[:lower:]' '[:upper:]' | fold -w 8 | paste -sd ' ' -
