#!/bin/bash

function install_golang(){
    bash_rc_path="${GUEST_HOME_DIR}/.bashrc";
	echo "
    echo --- add-apt-repository -y ppa:longsleep/golang-backports;
    sudo add-apt-repository -y ppa:longsleep/golang-backports;
    echo --- sudo apt-get update;
    sudo apt-get update;
    echo --- sudo apt-get install -y golang-go;

    sudo apt-get install -y golang-go;
    go version;
    sudo sed -i '$ a export GOPATH=\"${GUEST_HOME_DIR}/go\"' \"${bash_rc_path}\";
    sudo sed -i '$ a export GOBIN=\"${GUEST_HOME_DIR}/go/bin\"' \"${bash_rc_path}\";
    sudo sed -i '$ a export PATH=\"\$PATH:${GUEST_HOME_DIR}/go/bin\"' \"${bash_rc_path}\";
	" \
	| tr -d '\n' | tr -d '\t'
}
