#!/bin/bash

function set_wake_service(){
	echo "
      - content: |
          [Unit]
          Description = wake startup

          [Service]
          ExecStart = ${GUEST_HOME_DIR}/startup.sh
          Restart = no
          Type = simple
          User=${GUEST_USER}
          Group=${GUEST_USER}

          [Install]
          WantedBy = multi-user.target
          owner: root:root
        path: /etc/systemd/system/wake.service
        permissions: '0775'" | sed '1d'
}
