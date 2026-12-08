#!/bin/bash

function setup_pyenv(){
	bash_rc_name='.bashrc'
	pyenv_name='.pyenv'
	PYENV_ROOT="${GUEST_HOME_DIR}/.pyenv"
	local pyhton_main_version=3.13
	local python_version="${pyhton_main_version}.0"
	echo "
		mkdir -p ${GUEST_HOME_DIR}/${pyenv_name};
      	git clone https://github.com/pyenv/pyenv.git ${GUEST_HOME_DIR}/${pyenv_name};
      	sudo chown ${GUEST_USER}:${GUEST_USER} -R ${GUEST_HOME_DIR}/${pyenv_name};
      	sudo chmod 777 -R ${GUEST_HOME_DIR}/${pyenv_name};
      	export PATH=\"${PYENV_ROOT}/shims:${PYENV_ROOT}/bin:\\\${PATH}\";
      	sudo sed -i '$ a PYENV_ROOT=\"${GUEST_HOME_DIR}/${pyenv_name}\"' /root/${bash_rc_name};
      	sudo sed -i '$ a export PATH=\\\"\\\${PYENV_ROOT}/shims:\\\${PYENV_ROOT}/bin:\\\${PATH}\\\"' /root/${bash_rc_name};
      	sudo sed -i '$ a PYENV_ROOT=\"${GUEST_HOME_DIR}/${pyenv_name}\"' ${GUEST_HOME_DIR}/${bash_rc_name};
      	sudo sed -i '$ a export PATH=\\\"\\\${PYENV_ROOT}/shims:\\\${PYENV_ROOT}/bin:\\\${PATH}\\\"' ${GUEST_HOME_DIR}/${bash_rc_name};
      	pyenv install ${python_version};
      	pyenv global ${python_version};
      	${PYENV_ROOT}/versions/${python_version}/bin/python${pyhton_main_version} -m pip install --upgrade pip
      	" \
	| sed 's/\t//g' | sed 's/^\s*//g' | tr -d '\n'
}

# source ${GUEST_HOME_DIR}/${bash_rc_name};
