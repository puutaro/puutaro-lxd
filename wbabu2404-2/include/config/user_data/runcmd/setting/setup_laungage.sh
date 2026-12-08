#!/bin/bash

function setup_laungage(){
	echo "
	im-config -n fcitx5;
    locale-gen ja_JP.UTF-8;
	" | tr -d '\n' | tr -d '\t'
}

