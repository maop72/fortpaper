# General Specifications

- Program name: *fortpaper.py*
- Date: August 2026

# Operational Description

This program will be the reference implementation of the
FortPaper system, specified in fortpaper.md.

# Options Accepted from CLI

- t

  With the meaning described in fortpaper.md.

- n

  With the meaning described in fortpaper.md.

- d

  Debug. Temporary files will not be written to their usual
  location (`/tmp/fortpaper/PID`), but rather to
  `/tmp/fortpaper`. In addition, they will not be deleted upon
  program completion. The user should not use this option with a
  real wallet.

  In this mode, furthermore, the GPG password will not be
  prompted interactively from the user, but will instead be read
  from the file `gpg_password_example.txt` in the current directory.
  If it is not available for reading, the program will display a
  descriptive error and terminate.

  A `debug_info.txt` file will also be generated in the temporary
  directory. It will begin with the date and time of execution,
  followed by a description of the relevant steps taken,
  including detailed calls to external programs.

  Additionally, in this mode, the program will display a warning
  message at the start:

  WARNING. DEBUG MODE. NOT FOR REAL WALLET.

- T

  Template development mode. Equivalent to -d: same output
  directory (that is, `/tmp/fortpaper`, without PID), debug file,
  same warning, and additionally, does not require `template.svg`
  nor generate PDF sheets. The program will execute all necessary
  operations up to obtaining the temporary files that would be
  used to generate the sheets. Temporary files will not be
  deleted.

# Prerequisites

- The first thing the program will do is check that all
  dependencies are available: `gpg`, `ssss-split`, `qrencode`,
  `inkscape`.

- It will also check for the existence of the `template.svg` file
  in the current directory, containing the SVG template.

- If anything is missing, it will display a descriptive error and
  terminate without asking the user for input.

# Program Operation

- It will perform the operations specified in the `fortpaper.md`
  document.

- The values of `t` and `n` MUST satisfy the constraints
  specified in `fortpaper.md`. If they do not, the program will
  display an error and terminate.

- The program MUST check the exit status of all external tools it
  invokes. If any tool exits with an error, execution shall be
  considered failed.

- Input files will always be read from the current directory.

- PDF files containing the sheets will always be written to the
  current directory. If they already exist, the program will ask
  whether they should be overwritten or if the operation should
  be aborted. It will not offer the option to use a different
  filename.

- All other output files are temporary; they will always be
  written to `/tmp/fortpaper/PID` and deleted upon completion.
  PID represents the PID of the running `fortpaper` process.

  Using `/tmp` provides an additional security measure, as the
  system typically cleans this directory on reboot. However, the
  script does not rely on this: it always deletes
  `/tmp/fortpaper/PID` upon completion, unless the program was
  invoked with `-d` (or `-T`).

  The `/tmp/fortpaper` directory will be created if necessary.

- The `secret.zip` file will contain exactly the files
  `words.txt` and `passphrase.txt`. Nothing else.

- MUST validate all conditions specified in `fortpaper.md` before
  starting any cryptographic operation. If a condition is not
  met, the program MUST indicate the exact reason. For example,
  it is not enough to say "Wrong character". It should specify
  which character it is. It is not enough to say "BIP 39 must
  have 32 words", it should also indicate how many are currently
  present.

- After any error, the program MUST delete all files created
  during execution. In debug mode, it will preserve temporary
  files and any sheets generated during execution.

- The program will invoke `ssss` and use the shares exactly as
  received, without removing the initial digit and hyphen.

- For each share, two files will be written to the temporary
  directory:

  - `share-N.txt`
  - `share-N.svg`

  The first will contain the share in ASCII text, while the
  second will be an SVG containing the share encoded as a QR
  code.

- It will generate SHA-256 hashes. Each hash will be in a text
  file with the same name as the original, adding the `.sha256`
  suffix. That is:

      words.txt.sha256
      passphrase.txt.sha256

- It will add the hashes to the sheets in the designated location
  within the SVG template.

- The full encrypted secret will be represented by a single QR
  code. The content of the QR code will be exactly the ASCII
  Armor content of `secret.zip.asc`. It will also include the
  text version.

- On each sheet, the corresponding share will be printed, both in
  text and encoded in a QR code.

- QR codes will be generated in vector format using `qrencode`,
  in a manner similar to this:

      qrencode -t SVG -o /tmp/secret.svg < secret.zip.asc

## GPG Password Entry

- Prompted with echo enabled.
- Spaces are allowed and will be removed at the end of the
  process (shown with typed spaces to the user).
- Uppercase and lowercase characters are accepted, but will be
  normalized to uppercase at the end of the process.
- Validated to ensure exactly 64 characters remain.
- Validated to ensure all characters are hexadecimal.
- Re-prompted if validation fails.
- The typed password will be displayed.
- Confirmation entry requested a second time. Validated in the
  same manner. If uppercase/lowercase or space differences exist,
  the password is still considered matching. If it does not match
  the first entry, the program will ask the user whether to exit
  or re-enter the password.

# Error Codes

- The program will return 0 if execution was successful.

- The program will return non-zero values in case of error.

# Sheet Generation

Sheets will be generated by calling `fortpaper_template.py`, as
specified in `fortpaper_template.md`.

# Order of Operations

The script should follow approximately this order:

1.  Parse arguments
2.  Validate `t` and `n`
3.  Check dependencies
4.  Check input files
5.  Check that output files do not exist, prompting for overwrite
    confirmation if necessary.
6.  Create temporary directory
7.  Read and validate `words.txt`
8.  Read and validate `passphrase.txt`
9.  Prompt for and validate GPG password
10. Create `secret.zip`
11. Calculate hashes
12. Encrypt with GPG/AES-256
13. Generate `ssss` shares
14. Generate QR codes
15. Generate the *n* SVG sheets from `template.svg`
16. Convert the *n* SVG sheets to PDF, verifying no errors
    occurred.
17. Remove temporary files: all files except the final PDF
    sheets.
18. Terminate successfully.
