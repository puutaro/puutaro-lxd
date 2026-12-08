#!/bin/bash

function install_develop_tool(){
	echo "
	sudo apt-get install libncurses5;
	sudo apt install -y gcc make build-essential libssl-dev libffi-dev zlib1g-dev libbz2-dev libreadline-dev libsqlite3-dev libopencv-dev tk-dev wget curl llvm libncurses5-dev xz-utils libxml2-dev libxmlsec1-dev liblzma-dev;" \
	| tr -d '\n' | tr -d '\t'
}
