# BlockVault

[![License: GPL v3](https://img.shields.io/badge/license-GPLv3-blue.svg?style=flat-square)](https://www.gnu.org/licenses/gpl-3.0)
[![Language: Rust](https://img.shields.io/badge/rust-stable-orange.svg?style=flat-square&logo=rust)](https://www.rust-lang.org)
[![Release](https://img.shields.io/badge/CLI-v3.1.2-111318?style=flat-square)](https://github.com/chronoarchon/blockvault/releases)

BlockVault is an offline file and folder encryption tool written in Rust. It packs local folders into single `.block` archives locked with a BIP-39 12- or 24-word recovery phrase, Scrypt key derivation, AES-256-GCM authenticated encryption, and a SHA-256 Merkle tree.

No accounts. No servers. No "forgot password" link. If you lose your recovery phrase, your files stay locked.

<p align="center">
  <img src="assets/demo-workflow.png" alt="BlockVault CLI workflow" width="900">
</p>

Built by **[WinterShogun Tech](https://wintershogun.tech)** (`@chronoarchon`).

---

## How it works

- Recovery phrases use the standard BIP-39 2,048-word list (12 words for 128-bit entropy, 24 words for 256-bit), plus an optional extra passphrase.
- Key derivation runs through Scrypt (`N=16384, r=8, p=1`) to make brute-force guessing slow.
- File encryption uses AES-256-GCM with Additional Authenticated Data, so even a single flipped bit fails verification.
- Keys, seeds, and temporary plaintext buffers are wiped on drop with `zeroize`.
- An RFC 6962 Merkle tree (`0x00` leaf, `0x01` branch) lets you inspect a `.block` manifest and verify integrity before extracting anything.

---

## Install

### Desktop GUI (`v3.1.1`)

- Windows x64 installer: [`BlockVault_3.1.1_x64-setup.exe`](https://github.com/chronoarchon/blockvault/releases/download/v3.1.1/BlockVault_3.1.1_x64-setup.exe)
- Adds a graphical interface for Lock, Unlock, Inspect, Shamir M-of-N key splitting, image steganography, and 2-pass file shredding.

### Terminal CLI (`v3.1.2`)

- Debian / Ubuntu / Mint: [`blockvault_3.1.2_amd64.deb`](https://github.com/chronoarchon/blockvault/releases/download/v3.1.2/blockvault_3.1.2_amd64.deb)
- Fedora / RHEL: [`blockvault-3.1.2-1.x86_64.rpm`](https://github.com/chronoarchon/blockvault/releases/download/v3.1.2/blockvault-3.1.2-1.x86_64.rpm)
- Windows portable zip: [`blockvault-windows-x86_64.zip`](https://github.com/chronoarchon/blockvault/releases/download/v3.1.2/blockvault-windows-x86_64.zip)

Linux / macOS one-liner:
```bash
curl -fsSL https://raw.githubusercontent.com/chronoarchon/blockvault/main/install.sh | bash
```

Windows PowerShell:
```powershell
irm https://raw.githubusercontent.com/chronoarchon/blockvault/main/install.ps1 | iex
```

Cargo:
```bash
cargo install --git https://github.com/chronoarchon/blockvault.git
```

### Build the CLI from source

Note: `cargo build --release` at the root of this repository builds the **CLI** binary (`blockvault`).

```bash
git clone https://github.com/chronoarchon/blockvault.git
cd blockvault
cargo build --release
cargo test
```

---

## Usage examples

<p align="center">
  <img src="assets/screenshot-01-lock-edited.png" alt="Locking a folder with BlockVault" width="850">
</p>

```bash
# Lock a folder with a 12-word recovery phrase
blockvault lock ~/Downloads/documents

# Use a 24-word phrase and optional passphrase
blockvault lock ~/Downloads/documents --words 24 --passphrase

# Remove originals after locking
blockvault lock ~/Downloads/documents --replace

# Inspect archive manifest without decrypting
blockvault inspect ~/Downloads/documents.block

# Decrypt and verify integrity
blockvault unlock ~/Downloads/documents.block ~/Restored
```

---

## Other projects from WinterShogun Tech

- **[LynTerminal](https://github.com/chronoarchon/LynTerminal)** — Offline desktop POS, inventory, and Indian GST billing (free on Linux, commercial Windows license).
- **[LynDesk](https://github.com/chronoarchon/lyndesk)** — Offline desktop notes, tasks, alarms, and goal tracker.

---

## Contributing and license

Maintained solely by `@chronoarchon`. External pull requests are not accepted ([CONTRIBUTING.md](CONTRIBUTING.md)); bug reports are welcome in Issues.

Licensed under **GNU GPLv3** with a trademark notice (any modified distribution must remove WinterShogun Tech / BlockVault branding and logos). See [LICENSE](LICENSE).
