#!/bin/bash

function install_google_chrome(){
	echo "
	sudo bash -c 'echo "deb http://dl.google.com/linux/chrome/deb/ stable main" >> /etc/apt/sources.list.d/google.list';
	sudo wget -q -O - https://dl-ssl.google.com/linux/linux_signing_key.pub | sudo apt-key add - ;
	sudo apt update -y;
	sudo apt-get install google-chrome-stable -y; " \
	| tr -d '\n' | tr -d '\t'
}
