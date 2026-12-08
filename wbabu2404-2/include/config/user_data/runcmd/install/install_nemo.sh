#!/bin/bash

function install_nemo(){
	# TARGET_GLIB_SCHEMAS_DIR_PATH="/usr/share/glib-2.0/schemas"
	# NEMO_GSHEMAS_FILE_NAME='org.nemo.gschema.xml'
	# NEMO_GSHEMAS_FILE_PATH="${TARGET_GLIB_SCHEMAS_DIR_PATH}/${NEMO_GSHEMAS_FILE_NAME}"

	# sudo cp -arvf \"${SOURCE_OTHER_DIR_PATH}/${NEMO_GSHEMAS_FILE_NAME}\" \"${NEMO_GSHEMAS_FILE_PATH}\" ;
	# sudo chmod +x -R \"${NEMO_GSHEMAS_FILE_PATH}\";
	echo "
	sudo apt install -y nemo;
	xdg-mime default nemo.desktop inode/directory application/x-gnome-saved-search;
	gsettings set org.gnome.desktop.background show-desktop-icons false;
	gsettings set org.nemo.desktop show-desktop-icons true;
	" | tr -d '\n' | tr -d '\t'
}
