#!/bin/bash
set -e

# Raspberry Pi configuration
sudo raspi-config nonint do_i2c 0
sudo raspi-config nonint do_expand_rootfs

# Configure hardware
echo 'dtoverlay=gpio-ir-tx,gpio_pin=23' | sudo tee -a /boot/firmware/config.txt
echo 'dtoverlay=gpio-ir,gpio_pin=24' | sudo tee -a /boot/firmware/config.txt

# Install dependencies
sudo apt update
sudo apt install -y git lirc

# Configure LIRC
sudo mv /etc/lirc/lircd.conf.d/devinput.lircd.conf /etc/lirc/lircd.conf.d/devinput.lircd.dist
sudo sed -i 's/^driver\s*=.*/driver          = default/' /etc/lirc/lirc_options.conf
sudo sed -i 's/^device\s*=.*/device          = \/dev\/lirc0/' /etc/lirc/lirc_options.conf

# Set up SSH key
read -p "Enter your email for the SSH key: " email
ssh-keygen -t ed25519 -C "$email"
echo ""
echo "Your public key:"
cat ~/.ssh/id_ed25519.pub
echo ""
read -p "Add the above key to GitHub, then press Enter to continue..."

# Clone repositories
git clone git@github.com:TatuArvela/berryblast-api.git
git clone git@github.com:TatuArvela/berryblast-client.git

echo ""
echo "Setup complete. Run 'sudo reboot' to apply all changes."
echo "After rebooting, run berryblast-api/setup.sh and berryblast-client/setup.sh."
