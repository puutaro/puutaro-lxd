#!/bin/bash

function setup_input(){
	local inputrc_path="${GUEST_HOME_DIR}/.inputrc"
	echo "
	echo 'set enable-bracketed-paste off' >> '${inputrc_path}';
	sudo chmod 777 '${inputrc_path}';
	sudo chown ${GUEST_USER}:${GUEST_USER} '${inputrc_path}';
	" | tr -d '\n' | tr -d '\t'
}
