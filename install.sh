#!/usr/bin/env bash
# Zoren Multi-OS & Multi-Arch Production Installer
# Supports Linux (x86_64, aarch64, riscv64, armv7), macOS (Apple Silicon & Intel),
# Android Termux (aarch64), and FreeBSD (x86_64, aarch64).

set -euo pipefail

REPO="${ZOREN_REPO:-juniorsir/zoren}"
VERSION="${ZOREN_VERSION:-v4.7.5}"

echo "=========================================================="
echo "  Installing Zoren Language Toolchain (${VERSION})"
echo "=========================================================="

OS_RAW="$(uname -s | tr '[:upper:]' '[:lower:]')"
ARCH_RAW="$(uname -m)"

case "${ARCH_RAW}" in
    x86_64|amd64) TARGET_ARCH="x86_64" ;;
    aarch64|arm64) TARGET_ARCH="aarch64" ;;
    riscv64) TARGET_ARCH="riscv64" ;;
    armv7l|armv7|arm*) TARGET_ARCH="armv7" ;;
    *)
        echo "Unsupported CPU architecture: ${ARCH_RAW}"
        exit 1
        ;;
esac

case "${OS_RAW}" in
    linux)
        if [ -n "${TERMUX_VERSION:-}" ] || [ -d "/data/data/com.termux" ]; then
            TARGET_OS="linux" # Uses compatible Linux AArch64 runtime
        else
            TARGET_OS="linux"
        fi
        ;;
    darwin)
        TARGET_OS="macos"
        if [ "${TARGET_ARCH}" = "aarch64" ]; then
            TARGET_ARCH="arm64"
        fi
        ;;
    freebsd)
        TARGET_OS="freebsd"
        ;;
    mingw*|msys*|cygwin*)
        echo "Windows detected: use install.ps1 in PowerShell:"
        echo "  irm https://raw.githubusercontent.com/${REPO}/master/install.ps1 | iex"
        exit 0
        ;;
    *)
        echo "Unsupported OS: ${OS_RAW}"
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

if ! curl -fsSL "${DOWNLOAD_URL}" -o "${TMP_DIR}/${TARBALL}"; then
    echo "Prebuilt binary not available for ${TARGET_OS}-${TARGET_ARCH} yet."
    echo "Run 'zoren targets' or compile Zoren from source on ${TARGET_OS}-${TARGET_ARCH} with Cargo."
    exit 1
fi

tar -xzf "${TMP_DIR}/${TARBALL}" -C "${TMP_DIR}"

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

echo "Zoren ${VERSION} installed to ${BIN_DIR}/zoren (${TARGET_OS}-${TARGET_ARCH})."
