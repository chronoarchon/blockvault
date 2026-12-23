# BlockVault

[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg?style=flat-square)](https://www.gnu.org/licenses/gpl-3.0)
[![Language: Rust](https://img.shields.io/badge/Language-Rust-orange.svg?style=flat-square&logo=rust)](https://www.rust-lang.org)
[![Release](https://img.shields.io/badge/Release-v3.0.0-blueviolet.svg?style=flat-square)](https://github.com/chronoarchon/blockvault/releases)

BlockVault is a free, open-source file and folder encryption tool written in Rust. It locks local folders into single `.block` archives using BIP-39 12/24-word recovery phrases, Scrypt key derivation, AES-256-GCM encryption, and SHA-256 Merkle trees.

Everything runs offline on your machine. There are no accounts, no cloud servers, and no backdoor recovery if you lose your seed phrase.

<p align="center">
  <img src="assets/demo-workflow.png" alt="BlockVault CLI workflow" width="900">
</p>

> Built by **[WinterShogun Tech](https://wintershogun.tech)** (`@chronoarchon`). Looking for offline retail POS and GST billing? Check out **[LynTerminal](https://github.com/chronoarchon/LynTerminal)**.

---

## How It Works

- **BIP-39 Recovery Phrases:** Generates 12-word (128-bit) or 24-word (256-bit) seed phrases using the standard 2,048-word list, with an optional passphrase ("13th/25th word").
- **Scrypt Key Derivation:** Uses `N=16384, r=8, p=1` to slow down brute-force attacks.
- **AES-256-GCM:** Authenticated encryption with Additional Authenticated Data (AAD) so tampered files fail verification immediately.
- **Zeroize Memory Cleanup:** Wipes keys, seeds, and plaintext buffers from RAM when dropped.
- **RFC 6962 Merkle Trees:** Hashes files recursively (`0x00` leaf, `0x01` branch) so you can inspect a `.block` manifest and verify bit-level integrity before extracting.
- **Windows Desktop GUI (`v3.0.0`):** Adds Shamir 2-of-3 key splitting, LSB steganography, DoD 5220.22-M file shredding, panic wipe (`Ctrl+Shift+X`), and printable recovery cards.

---

## Install

### Windows Desktop GUI (`v3.0.0` — Free & Open Source)
Download the installer from [GitHub Releases](https://github.com/chronoarchon/blockvault/releases/tag/v3.0.0):
- [`BlockVault_3.0.0_x64-setup.exe`](https://github.com/chronoarchon/blockvault/releases/download/v3.0.0/BlockVault_3.0.0_x64-setup.exe)
- [`BlockVault_3.0.0_x64_en-US.msi`](https://github.com/chronoarchon/blockvault/releases/download/v3.0.0/BlockVault_3.0.0_x64_en-US.msi)

### CLI — Linux & macOS
```bash
curl -fsSL https://raw.githubusercontent.com/chronoarchon/blockvault/main/install.sh | bash
```

### CLI — Windows (PowerShell / CMD)
```powershell
irm https://raw.githubusercontent.com/chronoarchon/blockvault/main/install.ps1 | iex
```

Or install with Cargo on any platform:
```bash
cargo install --git https://github.com/chronoarchon/blockvault.git
```

### Build From Source
```bash
git clone https://github.com/chronoarchon/blockvault.git
cd blockvault
cargo build --release
```

---

## CLI Examples

### 1. Lock a folder or file

<p align="center">
  <img src="assets/screenshot-01-lock-edited.png" alt="Locking a folder with BlockVault" width="850">
</p>

```bash
# Encrypt ~/Downloads/documents into ~/Downloads/documents.block (12-word seed)
blockvault lock ~/Downloads/documents

# Use a 24-word seed and optional passphrase
blockvault lock ~/Downloads/documents --words 24 --passphrase

# Remove the original unencrypted files after locking
blockvault lock ~/Downloads/documents --replace
```

### 2. Inspect a `.block` file without decrypting

```bash
blockvault inspect ~/Downloads/documents.block
```

### 3. Unlock and verify

```bash
blockvault unlock ~/Downloads/documents.block ~/Restored
```

---

## Running Tests

```bash
cargo test
```

---

## More From WinterShogun Tech

| Project | What It Is | License |
| :--- | :--- | :--- |
| **[BlockVault](https://github.com/chronoarchon/blockvault)** | Offline file/folder vault (CLI & Desktop GUI) | GPLv3 (Free everywhere) |
| **[LynTerminal](https://wintershogun.tech)** | Offline desktop POS, inventory, & Indian GST billing | Free on Linux, Commercial Windows license |
| **[LynDesk](https://github.com/chronoarchon/lyndesk)** | Lightweight desktop notes, tasks, & goal tracker | Open Source |

---

## Contributing & License

- **Contributions:** This repo is solo-maintained by `@chronoarchon`. External pull requests are not accepted ([CONTRIBUTING.md](CONTRIBUTING.md)). Bug reports are welcome via GitHub Issues.
- **License:** Licensed under **GNU General Public License v3.0 (GPLv3)** with a WinterShogun Tech trademark notice (forks must rebrand and remove WinterShogun/BlockVault names and logos). See [LICENSE](LICENSE).
