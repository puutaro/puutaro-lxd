#!/bin/bash

function set_fix_ip_address(){
	TARGET_NET_PLAN_DIR_PATH="/etc/netplan"
	NET_PLAN_APPLY_FILE_NAME='99-cloud-init.yaml'
	NET_PLAN_APPLY_FILE_PATH="${TARGET_NET_PLAN_DIR_PATH}/${NET_PLAN_APPLY_FILE_NAME}"
	echo "
	sudo rm \"${TARGET_NET_PLAN_DIR_PATH}\"/* ;
	sudo cp -arvf \"${SOURCE_OTHER_DIR_PATH}/${NET_PLAN_APPLY_FILE_NAME}\" \"${NET_PLAN_APPLY_FILE_PATH}\" ;
	sudo sed -e 's/FIX_IP_ADDRESS/'${FIX_IPV4_ADDRESS}'/' -i \"${NET_PLAN_APPLY_FILE_PATH}\" && 
	wait;
	" | tr -d '\n' | tr -d '\t'
}
