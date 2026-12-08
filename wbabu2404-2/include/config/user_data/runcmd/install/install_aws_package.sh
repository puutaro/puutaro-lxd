#!/bin/bash

function install_aws_package(){
	# pychon37_command="${PYENV_ROOT}/versions/3.13.0/bin/python3.13"
	echo "
	sudo curl \"https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip\" -o \"awscliv2.zip\" && sudo unzip awscliv2.zip && sudo ./aws/install;
	" | tr -d '\n' | tr -d '\t'
}

# ${PYENV_PYCHON37_COMMAND} -m pip install  awscli --ignore-installed six;
#     ${PYENV_PYCHON37_COMMAND} pip install boto boto3 botocore;
#     sudo curl -o /usr/local/bin/ecs-cli https://amazon-ecs-cli.s3.amazonaws.com/ecs-cli-linux-amd64-latest;
# 	sudo apt install -y --no-install-recommends gnupg;
#     sudo chmod +x /usr/local/bin/ecs-cli;
