#!/bin/bash

function set_user_config(){
	echo "
    #cloud-config
    manage_etc_hosts: true
    timezone: Asia/Tokyo
    locale: ja_JP.utf8
    users:
      - name: ${GUEST_USER}
        sudo: ALL=(ALL) NOPASSWD:ALL
        groups: users, admin
        home: ${GUEST_HOME_DIR}
        shell: /bin/bash
        lock_passwd: false
    disable_root: false
    chpasswd:
      list: |
         ${GUEST_USER}:1621
      expire: False" | sed '1d'
}
