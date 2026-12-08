#!/bin/bash

function install_vscode(){
	echo "
	sudo curl https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > microsoft.gpg;
     install -o root -g root -m 644 microsoft.gpg /etc/apt/trusted.gpg.d/;
    sudo echo 'deb [arch=amd64] https://packages.microsoft.com/repos/vscode stable main' > '/etc/apt/sources.list.d/vscode.list';
    sudo apt update -y;
    sudo apt install code -y; " \
	| tr -d '\n' | tr -d '\t'
}
