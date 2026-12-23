#!/usr/bin/env bash
set -euo pipefail

# BlockVault One-Line Installer (Linux & macOS)
# Usage: curl -fsSL https://raw.githubusercontent.com/chronoarchon/blockvault/main/install.sh | bash

BIN_DIR="${HOME}/.local/bin"
REPO_SLUG="chronoarchon/blockvault"
INSTALL_DIR="${HOME}/.blockvault"

echo "=== Installing BlockVault ==="
mkdir -p "${BIN_DIR}"

OS="$(uname -s)"
ARCH="$(uname -m)"

# Fast path: download prebuilt Linux x86_64 binary from latest GitHub release (no git/rust needed)
if [[ "${OS}" == "Linux" && ( "${ARCH}" == "x86_64" || "${ARCH}" == "amd64" ) ]]; then
  TAR_URL="https://github.com/${REPO_SLUG}/releases/latest/download/blockvault-linux-x86_64.tar.gz"
  TMP_DIR="$(mktemp -d)"
  if curl -fsSL "${TAR_URL}" -o "${TMP_DIR}/bv.tar.gz"; then
    tar -xzf "${TMP_DIR}/bv.tar.gz" -C "${TMP_DIR}"
    mv -f "${TMP_DIR}/blockvault" "${BIN_DIR}/blockvault"
    chmod +x "${BIN_DIR}/blockvault"
    rm -rf "${TMP_DIR}"
    echo "Installed prebuilt BlockVault -> ${BIN_DIR}/blockvault"
    case ":${PATH}:" in
      *:"${BIN_DIR}":*) ;;
      *) echo "Add to PATH: export PATH=\"\${HOME}/.local/bin:\$PATH\"" ;;
    esac
    echo "Run 'blockvault --help' to get started."
    exit 0
  fi
  rm -rf "${TMP_DIR}"
fi

# Fallback: compile from source via Rust + Cargo
if ! command -v cargo >/dev/null 2>&1; then
  echo "Installing Rust via rustup..."
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
  # shellcheck disable=SC1091
  source "${HOME}/.cargo/env"
fi

rm -rf "${INSTALL_DIR}"
mkdir -p "${INSTALL_DIR}"
if command -v git >/dev/null 2>&1; then
  git clone --depth 1 --quiet "https://github.com/${REPO_SLUG}.git" "${INSTALL_DIR}"
else
  curl -fsSL "https://github.com/${REPO_SLUG}/archive/refs/heads/main.tar.gz" | tar -xz --strip-components=1 -C "${INSTALL_DIR}"
fi

cd "${INSTALL_DIR}"
cargo build --release --quiet
cp -f "${INSTALL_DIR}/target/release/blockvault" "${BIN_DIR}/blockvault"
chmod +x "${BIN_DIR}/blockvault"

echo "=== BlockVault built & installed -> ${BIN_DIR}/blockvault ==="
echo "Run 'blockvault --help' to get started."
