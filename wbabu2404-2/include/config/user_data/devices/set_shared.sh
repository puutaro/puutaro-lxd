#!/bin/bash

function set_shared(){
	echo "
  shared1:
    source: ${HOST_SHARE_DIR}
    path: ${GUEST_SHARE_DIR}
    type: disk" | sed '1d'
}
