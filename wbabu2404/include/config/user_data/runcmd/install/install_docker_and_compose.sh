#!/bin/bash

function install_docker_and_compose(){
	# DOCKER_COMPOSE_FILE_NAME='docker-compose'
	# DOCKER_COMPOSE_FILE_PATH="${TARGET_USR_LOCAL_BIN_DIR}/${DOCKER_COMPOSE_FILE_NAME}"
	echo "

		echo docker setup;
		for pkg in docker.io docker-doc docker-compose \
			docker-compose-v2 podman-docker containerd runc; \
		do sudo apt-get -y remove \$pkg; done;

		sudo apt-get -y update;
		sudo apt-get -y install ca-certificates curl;

		sudo install -m 0755 -d /etc/apt/keyrings;
		sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
		  -o /etc/apt/keyrings/docker.asc;
		sudo chmod a+r /etc/apt/keyrings/docker.asc;
		echo ssetup docker22;
		echo 'deb [arch=\$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc]  https://download.docker.com/linux/ubuntu \$(. /etc/os-release && echo \$VERSION_CODENAME) stable' | sudo tee /etc/apt/sources.list.d/docker.list;
		 echo docker install; 
		sudo apt-get update -y;
		sudo apt-get install -y docker-ce docker-ce-cli \
		  containerd.io docker-buildx-plugin docker-compose-plugin;
		  sudo usermod -aG docker ${GUEST_USER} ;
		" \
	| tr -d '\n' | tr -d '\t'
}
# install_docker_and_composee
		# sudo apt-get update -y
		# sudo apt-get install -y docker-ce docker-ce-cli \
		#   containerd.io docker-buildx-plugin docker-compose-plugin

		# curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add - ;
		# sudo apt-key fingerprint 0EBFCD88 ;
		# sudo add-apt-repository 'deb [arch=amd64] https://download.docker.com/linux/ubuntu \$(lsb_release -cs) stable'  ;
		# sudo apt-get update -y ;
		# sudo apt-get install -y docker-ce ;
		# sudo usermod -aG docker ${GUEST_USER} ;
		# sudo mkdir -p /usr/local/libexec/docker/cli-plugins;
		# cd /usr/local/libexec/docker/cli-plugins;
		# sudo curl -L https://github.com/docker/compose/releases/download/v2.6.1/docker-compose-linux-x86_64 -o docker-compose;
		# sudo chmod +x docker-compose;


# sudo curl -L 'https://github.com/docker/compose/releases/download/1.26.0/docker-compose-\$(uname -s)-\$(uname -m)' -o \"${DOCKER_COMPOSE_FILE_PATH}\";
# sudo chmod +x \"${TARGET_USR_LOCAL_BIN_DIR}/${DOCKER_COMPOSE_FILE_NAME}\" ;
