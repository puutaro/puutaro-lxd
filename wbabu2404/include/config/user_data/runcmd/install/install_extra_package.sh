#!/bin/bash

function install_extra_package(){
	echo "
	sudo apt install -y seahorse snapd dex gufw vino gdebi cifs-utils smbclient mtools gimp file-roller mousepad catfish yad thunar-archive-plugin nkf zip unzip jq  gdb ssmtp tree ibus-mozc emacs-mozc openssh-server openssh-client;
	" | tr -d '\n' | tr -d '\t'
}
