#!/bin/bash

# Recovery-safe T2 ISO downloader — no heredocs, no temp files on root
# Cache-busted version
# Download to data volume first, then run:
#   curl -fsSL -o iso.sh https://raw.githubusercontent.com/lquessenberry/t2-iso-recovery/main/iso-recovery.sh?v=2
#   chmod +x iso.sh && ./iso.sh

set -e

DOWNLOAD_DIR="/Volumes/Macintosh HD - Data/t2iso"
mkdir -p "$DOWNLOAD_DIR"
cd "$DOWNLOAD_DIR"

latest=v7.3.4-2
latestkver=$(echo $latest | cut -d "v" -f 2 | cut -d "-" -f 1)

echo
echo "Choose the flavour of Ubuntu you wish to install:"
echo
echo "1. Ubuntu"
echo "2. Kubuntu"
echo "3. Ubuntu Unity"
echo "4. Ubuntu Budgie"
echo "5. Ubuntu Cinnamon"
echo "6. Ubuntu MATE"
echo "7. Xubuntu"
echo
echo "Type your choice (1, 2 etc.) from the above list and press return."
read flavinput

case "$flavinput" in
	1) flavour=ubuntu; flavourcap=Ubuntu ;;
	2) flavour=kubuntu; flavourcap=Kubuntu ;;
	3) flavour=ubuntu-unity; flavourcap="Ubuntu Unity" ;;
	4) flavour=ubuntu-budgie; flavourcap="Ubuntu Budgie" ;;
	5) flavour=ubuntucinnamon; flavourcap="Ubuntu Cinnamon" ;;
	6) flavour=ubuntu-mate; flavourcap="Ubuntu MATE" ;;
	7) flavour=xubuntu; flavourcap="Xubuntu" ;;
	*) echo "Invalid input. Aborting!"; exit 1 ;;
esac

echo
echo "Choose the version of Ubuntu you wish to install:"
echo
echo "1. 24.04 LTS - Noble Numbat"
echo "2. 26.04 LTS - Resolute Raccoon"
echo
echo "Type your choice (1 or 2) from the above list and press return."
read verinput

case "$verinput" in
	1)
		iso="${flavour}-24.04-${latestkver}-t2-noble"
		ver="24.04 LTS - Noble Numbat"
		;;
	2)
		iso="${flavour}-26.04-${latestkver}-t2-resolute"
		ver="26.04 - Resolute Raccoon"
		;;
	*) echo "Invalid input. Aborting!"; exit 1 ;;
esac

echo
echo "Downloading Part 1 for ${flavourcap} ${ver}"
echo
curl -#L "https://github.com/t2linux/T2-Ubuntu/releases/download/${latest}/${iso}.iso.00" > "${iso}.iso"

echo
echo "Downloading Part 2 for ${flavourcap} ${ver}"
echo
curl -#L "https://github.com/t2linux/T2-Ubuntu/releases/download/${latest}/${iso}.iso.01" >> "${iso}.iso"

echo
echo "Downloading Part 3 for ${flavourcap} ${ver}"
echo
curl -#L "https://github.com/t2linux/T2-Ubuntu/releases/download/${latest}/${iso}.iso.02" >> "${iso}.iso"

echo
echo "Downloading Part 4 for ${flavourcap} ${ver}"
echo
curl -#L "https://github.com/t2linux/T2-Ubuntu/releases/download/${latest}/${iso}.iso.03" >> "${iso}.iso"

echo
echo "ISO saved to: $DOWNLOAD_DIR/${iso}.iso"
echo
echo "Write it to disk5 with:"
echo "  diskutil unmountDisk /dev/disk5"
echo "  dd if=\"$DOWNLOAD_DIR/${iso}.iso\" of=/dev/rdisk5 bs=4m"
