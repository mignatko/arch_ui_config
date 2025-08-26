#!/bin/sh

set -x

SCRIPT_DIR=$(dirname "$0")
echo $SCRIPT_DIR

# Clear prev config
rm -rf ~/.config/{sway,waybar,mako,alacritty} ~/.cache/{fontconfig,gtk-4.0,mesa_shader_cache,mesa_shader_cache_db,wofi-drun}

# Copy and clean etalon config for sway
mkdir -p ~/.config/sway/conf.d
sed -n '1,/^[[:space:]]*bar[[:space:]]*{/{/^[[:space:]]*bar[[:space:]]*{/q;p}' /etc/sway/config > ~/.config/sway/config
printf '\ninclude ~/.config/sway/conf.d/*.conf\n' >> ~/.config/sway/config

# Add sway user config sections
cp -r ~/$SCRIPT_DIR/sway/* ~/.config/sway/conf.d
# TODO: remove when sure that the following files are valid
sed -i 's/\r$//' ~/.config/sway/conf.d/*.conf ~/.config/sway/config

# Make sure needed packages installed
sudo pacman -S --needed --noconfirm \
  sway swaybg swayidle swaylock \
  waybar xorg-xwayland wofi mako alacritty \
  xdg-desktop-portal xdg-desktop-portal-wlr xdg-desktop-portal-gtk \
  polkit-gnome lxqt-policykit \
  network-manager-applet \
  pipewire pipewire-pulse wireplumber pavucontrol \
  wl-clipboard grim slurp swappy \
  brightnessctl pamixer playerctl \
  noto-fonts noto-fonts-emoji ttf-jetbrains-mono-nerd \
  gsimplecal

mkdir -p ~/.config/{waybar,mako,alacritty}

# Copy waybar config
cp -r ~/$SCRIPT_DIR/waybar ~/.config
