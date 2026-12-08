#!/bin/bash

function add_smb_conf(){
  target_smb_conf_path="/etc/samba/smb.conf"
  echo "
      - sudo apt install -y samba
      - sed -i "25i\ \   dos charset = CP932\n   unix charset = UTF-8\n" "${target_smb_conf_path}"
      -
        - sh
        - -c
        - |+
          cat >> ${target_smb_conf_path} <<EOF
            [share]
               path = ${GUEST_SHARE_DIR}
               writable = yes
               guest ok = yes
               guest only = yes
               create mode = 0777
               directory mode = 0777
          EOF" | sed '1d'
}
