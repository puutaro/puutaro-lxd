#!/bin/bash

function install_sublime_text(){
	echo "
	sudo wget -qO - https://download.sublimetext.com/sublimehq-pub.gpg | sudo apt-key add - ;
    sudo echo 'deb https://download.sublimetext.com/ apt/stable/' | sudo tee /etc/apt/sources.list.d/sublime-text.list;
    sudo apt update -y;
    sudo apt install sublime-text -y ;
    sudo ln -s /opt/sublime_text/sublime_text ${TARGET_USR_LOCAL_BIN_DIR}/subl; " \
	| tr -d '\n' | tr -d '\t'
}
