#!/bin/bash
# ═══════════════════════════════════════════════════════
#  BSPWM Setup Installer — Arch Linux
# ═══════════════════════════════════════════════════════

echo "Installing packages..."
sudo pacman -S --needed \
    bspwm sxhkd \
    polybar \
    rofi \
    picom \
    dunst \
    kitty \
    feh \
    scrot \
    brightnessctl \
    pulseaudio pavucontrol \
    xorg-server xorg-xinit xorg-xsetroot \
    ttf-jetbrains-mono-nerd \
    thunar \
    libinput \
    xdotool

# libinput-gestures is in AUR
echo "Installing libinput-gestures from AUR..."
if command -v yay &>/dev/null; then
    yay -S --needed libinput-gestures
elif command -v paru &>/dev/null; then
    paru -S --needed libinput-gestures
else
    echo "No AUR helper found. Install libinput-gestures manually:"
    echo "  git clone https://aur.archlinux.org/libinput-gestures.git"
    echo "  cd libinput-gestures && makepkg -si"
fi

# Add user to input group (required for touchpad access)
sudo gpasswd -a "$USER" input

echo "Creating config directories..."
mkdir -p ~/.config/bspwm
mkdir -p ~/.config/sxhkd
mkdir -p ~/.config/polybar
mkdir -p ~/.config/rofi
mkdir -p ~/Pictures/Screenshots

echo "Copying config files..."
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

cp "$SCRIPT_DIR/bspwm/bspwmrc"          ~/.config/bspwm/bspwmrc
cp "$SCRIPT_DIR/sxhkd/sxhkdrc"          ~/.config/sxhkd/sxhkdrc
cp "$SCRIPT_DIR/polybar/config.ini"      ~/.config/polybar/config.ini
cp "$SCRIPT_DIR/polybar/launch.sh"       ~/.config/polybar/launch.sh
cp "$SCRIPT_DIR/rofi/launcher.rasi"      ~/.config/rofi/launcher.rasi
cp "$SCRIPT_DIR/rofi/powermenu.sh"       ~/.config/rofi/powermenu.sh
cp "$SCRIPT_DIR/libinput-gestures.conf"  ~/.config/libinput-gestures.conf

echo "Setting permissions..."
chmod +x ~/.config/bspwm/bspwmrc
chmod +x ~/.config/polybar/launch.sh
chmod +x ~/.config/rofi/powermenu.sh

echo "Setting up .xinitrc..."
if ! grep -q "exec bspwm" ~/.xinitrc 2>/dev/null; then
    echo "exec bspwm" >> ~/.xinitrc
fi

echo ""
echo "╔══════════════════════════════════════╗"
echo "║  Done! Check these before starting:  ║"
echo "╠══════════════════════════════════════╣"
echo "║  1. Edit polybar network interface:  ║"
echo "║     ip link  →  find your wlan name  ║"
echo "║     ~/.config/polybar/config.ini     ║"
echo "║     module/network → interface=      ║"
echo "║                                      ║"
echo "║  2. Set a wallpaper:                 ║"
echo "║     Uncomment feh line in bspwmrc    ║"
echo "║                                      ║"
echo "║  3. Enable gestures (log out first):  ║"
echo "║     libinput-gestures-setup start     ║"
echo "║     libinput-gestures-setup autostart ║"
echo "║                                      ║"
echo "║  4. Start bspwm:                     ║"
echo "║     startx                           ║"
echo "╚══════════════════════════════════════╝"
