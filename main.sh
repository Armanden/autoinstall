#!/usr/bin/env bash

set -e

# Auto install script for common tools

echo "Detecting operating system..."

OS="$(uname -s)"

install_linux() {
    echo "Operating System: Linux"

    DISTRO="$(grep '^ID=' /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"')"
    [ -n "$DISTRO" ] && echo "Distribution: $DISTRO"

    if command -v apt >/dev/null 2>&1; then
        echo "Using apt"
        sudo apt update
        sudo apt install -y micro mpd mpc ncmpcpp mpv firefox texlive-latex-base texlive-latex-recommended texlive-latex-extra
    elif command -v dnf >/dev/null 2>&1; then
        echo "Using dnf"
        sudo dnf install -y micro mpd mpc ncmpcpp mpv firefox texlive-scheme-medium
    elif command -v pacman >/dev/null 2>&1; then
        echo "Using pacman"
        sudo pacman -Sy --noconfirm micro mpd mpc ncmpcpp mpv firefox texlive-most
    else
        echo "No supported package manager found"
        exit 1
    fi
    install_sioyek
}

install_sioyek() {
    echo "Installing sioyek..."
    if command -v sioyek >/dev/null 2>&1; then
        echo "sioyek already installed"
        return
    fi
    if command -v pacman >/dev/null 2>&1; then
        sudo pacman -Sy --noconfirm sioyek && return
    elif command -v pkg >/dev/null 2>&1; then
        sudo pkg install -y sioyek && return
    elif command -v pkg_add >/dev/null 2>&1; then
        doas pkg_add -v sioyek && return
    fi
    # Fallback: download AppImage (Linux only)
    if [[ "$(uname -s)" == "Linux" ]]; then
        echo "Downloading sioyek AppImage..."
        curl -L -o /tmp/sioyek.AppImage "https://github.com/ahrm/sioyek/releases/latest/download/sioyek.AppImage"
        chmod +x /tmp/sioyek.AppImage
        sudo mv /tmp/sioyek.AppImage /usr/local/bin/sioyek && return
    fi
    echo "sioyek not available for this system"
}

install_freebsd() {
    echo "Operating System: FreeBSD"
    sudo pkg update
    sudo pkg install -y micro mpd mpc ncmpcpp mpv firefox texlive-full
    install_sioyek
}

install_openbsd() {
    echo "Operating System: OpenBSD"
    doas pkg_add -v micro mpd mpc ncmpcpp mpv firefox texlive_texmf-full
    install_sioyek
}

case "$OS" in
    Linux*)
        install_linux
        ;;
    FreeBSD*)
        install_freebsd
        ;;
    OpenBSD*)
        install_openbsd
        ;;
    *)
        echo "Operating System: Unknown ($OS)"
        exit 1
        ;;
esac
