#!/bin/bash

function setup_chmod_chown_in_home(){
	echo "
	sudo chown ${GUEST_USER}:${GUEST_USER} -R ${GUEST_HOME_DIR};
    sudo chmod 777 -R  -R ${GUEST_HOME_DIR};
	" | tr -d '\n' | tr -d '\t'
}
