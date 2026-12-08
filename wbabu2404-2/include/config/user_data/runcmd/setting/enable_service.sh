#!/bin/bash

function enable_service(){
	echo "
	sudo systemctl restart smbd nmbd;
    sudo systemctl enable smbd nmbd;
    sudo systemctl daemon-reload;
    sudo systemctl enable wake.service;" \
	| tr -d '\n' | tr -d '\t'
}
