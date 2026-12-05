#!/usr/bin/env bash
# Zoren Production Installer
# Downloads and installs the latest official Zoren compiler binary, stdlib, and plugins.

set -euo pipefail

REPO="${ZOREN_REPO:-juniorsir/zoren}"
VERSION="${ZOREN_VERSION:-v4.7.5}"

echo "=========================================================="
echo "  ⚡ Installing Zoren Language Toolchain (${VERSION})"
echo "=========================================================="

OS="$(uname -s | tr '[:upper:]' '[:lower:]')"
ARCH="$(uname -m)"

case "${ARCH}" in
    x86_64|amd64) TARGET_ARCH="x86_64" ;;
    aarch64|arm64) TARGET_ARCH="aarch64" ;;
    *)
        echo "❌ Unsupported architecture: ${ARCH} (supported: aarch64, x86_64)"
        exit 1
        ;;
esac

case "${OS}" in
    linux) TARGET_OS="linux" ;;
    darwin)
        TARGET_OS="macos"
        TARGET_ARCH="arm64"
        ;;
    *)
        echo "❌ Unsupported OS: ${OS} (supported: Linux, macOS)"
        exit 1
        ;;
esac

TARBALL="zoren-${VERSION}-${TARGET_OS}-${TARGET_ARCH}.tar.gz"
DOWNLOAD_URL="https://github.com/${REPO}/releases/download/${VERSION}/${TARBALL}"

if [ -n "${PREFIX:-}" ]; then
    INSTALL_BASE="${PREFIX}"
elif [ -w "/usr/local/bin" ]; then
    INSTALL_BASE="/usr/local"
elif sudo -n true 2>/dev/null; then
    INSTALL_BASE="/usr/local"
    USE_SUDO="true"
else
    INSTALL_BASE="${HOME}/.local"
fi

BIN_DIR="${INSTALL_BASE}/bin"
SHARE_DIR="${INSTALL_BASE}/share/zoren"
ZOREN_HOME="${HOME}/.zoren"

echo "--> Platform    : ${TARGET_OS}-${TARGET_ARCH}"
echo "--> Install Bin : ${BIN_DIR}/zoren"
echo "--> Downloading : ${DOWNLOAD_URL}"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "${TMP_DIR}"' EXIT

curl -fsSL "${DOWNLOAD_URL}" -o "${TMP_DIR}/${TARBALL}"
tar -xzf "${TMP_DIR}/${TARBALL}" -C "${TMP_DIR}"

# Support both flat archives (./bin/zoren) and nested archives (./zoren-v4.7.5-.../bin/zoren)
PKG_ROOT="${TMP_DIR}"
if [ -d "${TMP_DIR}/zoren-${VERSION}-${TARGET_OS}-${TARGET_ARCH}" ]; then
    PKG_ROOT="${TMP_DIR}/zoren-${VERSION}-${TARGET_OS}-${TARGET_ARCH}"
fi

run_priv() {
    if [ "${USE_SUDO:-false}" = "true" ]; then
        sudo "$@"
    else
        "$@"
    fi
}

run_priv mkdir -p "${BIN_DIR}" "${SHARE_DIR}/std" "${SHARE_DIR}/plugins"
run_priv cp "${PKG_ROOT}/bin/zoren" "${BIN_DIR}/zoren"
run_priv chmod +x "${BIN_DIR}/zoren"

if [ -d "${PKG_ROOT}/std" ]; then
    run_priv cp -r "${PKG_ROOT}/std/." "${SHARE_DIR}/std/"
    mkdir -p "${ZOREN_HOME}/std"
    cp -r "${PKG_ROOT}/std/." "${ZOREN_HOME}/std/"
fi

if [ -d "${PKG_ROOT}/plugins" ]; then
    run_priv cp -r "${PKG_ROOT}/plugins/." "${SHARE_DIR}/plugins/"
    mkdir -p "${ZOREN_HOME}/plugins"
    cp -r "${PKG_ROOT}/plugins/." "${ZOREN_HOME}/plugins/"
fi

echo ""
echo "✅ Zoren ${VERSION} installed successfully!"
echo "   Run 'zoren' to launch the interactive REPL, or 'zoren --help' for quick commands."
if ! command -v zoren >/dev/null 2>&1; then
    echo "⚠️ Add ${BIN_DIR} to PATH: export PATH=\"${BIN_DIR}:\$PATH\""
fi
echo "=========================================================="
