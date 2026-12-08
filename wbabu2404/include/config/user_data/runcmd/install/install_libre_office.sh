#!/bin/bash

function install_libre_office(){
	echo "
	sudo apt install -y libreoffice-math libreoffice-writer libreoffice-impress libreoffice-calc libreoffice-draw libreoffice-gtk3 libreoffice-style-breeze libreoffice-style-sifr libreoffice-style-colibre libreoffice-pdfimport libreoffice-l10n-ja libreoffice-help-ja libreoffice-gtk;
    sudo cp -arvf ${SOURCE_LXD_DIR_PATH}/fre_app/libreoffice/* /usr/share/applications/; 
    sudo chmod +x -R /usr/share/applications;" \
	| tr -d '\n' | tr -d '\t'
}
