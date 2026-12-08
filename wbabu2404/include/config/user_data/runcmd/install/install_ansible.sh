#!/bin/bash

function install_ansible(){
	echo "
	export ANSIBLE_ROOT=\"${GUEST_HOME_DIR}/.ansible\";
	sudo apt-add-repository -y ppa:ansible/ansible;
	sudo apt update -y;
	sudo apt install -y ansible;
    ansible-galaxy collection install amazon.aws community.aws community.general ansible.posix;
	" | tr -d '\n' | tr -d '\t'
}
