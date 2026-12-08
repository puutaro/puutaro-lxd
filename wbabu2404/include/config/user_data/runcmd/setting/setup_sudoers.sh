#!/bin/bash

function setup_sudoers(){
	sudoers_path='/etc/sudoers'
	echo "
		export PYENV_ROOT='${GUEST_HOME_DIR}/.pyenv';
		export ANSIBLE_ROOT='${GUEST_HOME_DIR}/.ansible';
		sed -i '11 s/Defaults/#Defaults/g' /etc/sudoers;
		sed -i '12i Defaults    env_keep += \\\"PATH\\\" '  '${sudoers_path}';
		sed -i '13i Defaults    env_keep += \\\"PYENV_ROOT\\\" '  '${sudoers_path}';
		sed -i '14i Defaults    env_keep += \\\"ANSIBLE_ROOT\\\" ' '${sudoers_path}';" \
	 | tr -d '\n'  | tr -d '\t'
}
