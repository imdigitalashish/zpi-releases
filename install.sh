#!/bin/bash
set -euo pipefail

REPO="imdigitalashish/zpi-releases"
INSTALL_DIR="${ZPI_INSTALL_DIR:-$HOME/.zpi/bin}"

# Detect OS
OS="$(uname -s)"
if [ "$OS" != "Darwin" ]; then
  echo "Error: This installer is for macOS only. Detected: $OS"
  exit 1
fi

# Detect architecture
ARCH="$(uname -m)"
case "$ARCH" in
  arm64|aarch64) TARGET="darwin-arm64" ;;
  x86_64)        TARGET="darwin-x64" ;;
  *)
    echo "Error: Unsupported architecture: $ARCH"
    exit 1
    ;;
esac

# Get latest release tag
echo "Fetching latest release..."
TAG=$(curl -fsSL "https://api.github.com/repos/${REPO}/releases/latest" | grep '"tag_name"' | head -1 | sed -E 's/.*"tag_name": *"([^"]+)".*/\1/')

if [ -z "$TAG" ]; then
  echo "Error: Could not determine latest release."
  exit 1
fi

VERSION="${TAG#v}"
ARCHIVE="zpi-v${VERSION}-${TARGET}.tar.gz"
URL="https://github.com/${REPO}/releases/download/${TAG}/${ARCHIVE}"

echo "Installing zpi v${VERSION} for macOS ${TARGET}..."
echo "Download: ${URL}"
echo "Install directory: ${INSTALL_DIR}"
echo ""

# Create install directory
mkdir -p "$INSTALL_DIR"

# Download and extract
TMPFILE="$(mktemp)"
trap 'rm -f "$TMPFILE"' EXIT

curl -fSL --progress-bar "$URL" -o "$TMPFILE"
tar -xzf "$TMPFILE" -C "$INSTALL_DIR"
chmod +x "$INSTALL_DIR/zpi"

echo ""
echo "zpi v${VERSION} installed to: ${INSTALL_DIR}/zpi"
echo ""

# Check if install dir is in PATH
if ! echo "$PATH" | tr ':' '\n' | grep -qx "$INSTALL_DIR"; then
  SHELL_NAME="$(basename "$SHELL")"
  case "$SHELL_NAME" in
    zsh)
      PROFILE="$HOME/.zshrc"
      ;;
    bash)
      PROFILE="$HOME/.bash_profile"
      ;;
    fish)
      echo "Run: fish_add_path ${INSTALL_DIR}"
      echo ""
      echo "Run 'zpi --version' to verify."
      exit 0
      ;;
    *)
      PROFILE="$HOME/.profile"
      ;;
  esac

  echo "Adding zpi to PATH in ${PROFILE}..."
  echo "" >> "$PROFILE"
  echo "# zpi" >> "$PROFILE"
  echo "export PATH=\"${INSTALL_DIR}:\$PATH\"" >> "$PROFILE"
  echo ""
  echo "Run 'source ${PROFILE}' or open a new terminal, then:"
fi

echo "Run 'zpi --version' to verify."
