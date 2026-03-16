# Berry Blast

Berry Blast is a Raspberry Pi-based media remote control. This is a personal project, and its software components are currently private.

## Set up Raspberry Pi
* Image and configure SD card with Raspberry Pi Imager
* SSH in
```
ssh-copy-id berryblast@berryblast.local
```

## Setup
```
curl -sSL https://raw.githubusercontent.com/TatuArvela/berryblast/main/setup.sh | bash
```

The script will:
* Configure the Raspberry Pi (I2C, filesystem expansion)
* Configure hardware (IR GPIO pins)
* Install dependencies (git, lirc)
* Configure LIRC
* Generate an SSH key and prompt you to add it to GitHub
* Clone `berryblast-api` and `berryblast-client`

Reboot when prompted, then run:
```
sh berryblast-api/setup.sh
sh berryblast-client/setup.sh
```
