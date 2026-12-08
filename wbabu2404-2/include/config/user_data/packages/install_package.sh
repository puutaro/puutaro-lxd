#!/bin/bash

function install_package(){
	echo "
      - x11-apps
      - mesa-utils
      - smbclient
      - apt-transport-https
      - ca-certificates
      - curl
      - software-properties-common
      - libxshmfence-dev
      - git
      - wget
      - xfce4-terminal
      - firefox
      - language-pack-ja-base
      - language-pack-ja
      - fonts-noto-cjk
      - fcitx5
      - fcitx5-mozc" | sed '1d'
}
