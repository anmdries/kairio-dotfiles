#!/bin/bash

set -e

DOTFILES="$HOME/kairio-dotfiles"

echo "=================================="
echo "  Kairio Dotfiles Installer"
echo "=================================="

# -----------------------------
# 1. BASE SYSTEM
# -----------------------------
echo "[1/4] Instalando sistema base..."

sudo pacman -S --needed \
    hyprland \
    waybar \
    wofi \
    kitty \
    dolphin \
    vim \
    zsh \
    btop \
    flatpak \
    git \
    curl \
    fastfetch \
    networkmanager \
    pipewire \
    wireplumber \
    wl-clipboard \
    brightnessctl \
    xsettingsd \
    hyprshot \
    satty

# -----------------------------
# 2. PARU
# -----------------------------
echo "[2/4] Verificando paru..."

if ! command -v paru &> /dev/null; then
    sudo pacman -S --needed base-devel git

    git clone https://aur.archlinux.org/paru.git
    cd paru
    makepkg -si
    cd ..
    rm -rf paru
fi

# -----------------------------
# 3. AUR PACKAGES
# -----------------------------
echo "[3/4] Instalando AUR..."

paru -S --needed \
    swww \
    mvpaper \
    noctalia-git

# -----------------------------
# 4. DOTFILES INSTALL (CLAVE)
# -----------------------------
echo "[4/4] Instalando configs..."

mkdir -p "$HOME/.config"

# copiar TODO hypr + apps
cp -r "$DOTFILES/configs/"* "$HOME/.config/"

# scripts ejecutables
mkdir -p "$HOME/.local/bin"
cp -r "$DOTFILES/configs/scripts/"* "$HOME/.local/bin/" 2>/dev/null || true
chmod +x "$HOME/.local/bin/"*

# activar zsh (IMPORTANTE)
chsh -s /bin/zsh

echo "=================================="
echo " Instalación completa ✔"
echo " REINICIA SESIÓN"
echo "=================================="
 
