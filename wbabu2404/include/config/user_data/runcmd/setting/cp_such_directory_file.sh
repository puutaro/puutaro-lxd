#!/bin/bash

function cp_such_directory_file(){
	echo "
	mkdir -p ${GUEST_SHARE_DIR};
	mkdir -p ${CONFIG_PATH};
    sudo cp -arvf ${SOURCE_HOME_DIR_PATH}/. ${GUEST_HOME_DIR}/;
    sudo sed -e \"$ a cd ${GUEST_SHARE_DIR//\//\\\/}\" -i ${GUEST_HOME_DIR}/.bashrc;
	" | tr -d '\n' | tr -d '\t'
	# sudo mkdir -p ${ROOT_GH_DIR_PATH};
	#  sudo cp -arvf ${SOURCE_HOME_DIR_PATH}/.gitconfig ${ROOT_HOME_DIR_PATH}/;
	#  sudo cp -arvf ${SOURCE_HOME_DIR_PATH}/.config/gh/. ${ROOT_GH_DIR_PATH}/;
}
