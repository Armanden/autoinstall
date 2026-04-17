#welcome to my auto install script

#firstly we need to identify the operating system

#then install the programs (sioyek, micro, latex(better option tbh)/typst, ncmpcpp+mpd+mpc, mpv, compilers(rust odin golang), librewolf or sm other browser, '' )

#!/usr/bin/env bash

#!/usr/bin/env bash

set -e

echo "Detecting operating system..."

OS="$(uname -s)"

install_linux() {
    echo "Operating System: Linux"

    DISTRO="$(grep '^ID=' /etc/os-release 2>/dev/null | cut -d= -f2 | tr -d '"')"
    [ -n "$DISTRO" ] && echo "Distribution: $DISTRO"

    # Detect package manager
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
}

install_freebsd() {
    echo "Operating System: FreeBSD"
    sudo pkg update
    sudo pkg install -y micro mpd mpc ncmpcpp mpv firefox texlive-full
}

install_openbsd() {
    echo "Operating System: OpenBSD"
    doas pkg_add -v micro mpd mpc ncmpcpp mpv firefox texlive_texmf-full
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

# need to download sioyek 

#curl https://github.com/ahrm/sioyek/archive/refs/tags/v2.0.0.tar.gz
#tar -xvf sioyek_v2.0.0.tar.gz 
#cd sioyek_v2.0.0


