#!/bin/bash


port_forword_xrdp_in_local(){
    echo "
  xrdp:
    bind: host
    connect: tcp:${FIX_IPV4_ADDRESS}:3389
    listen: tcp:${HOST_FIX_IPV4_ADDRESS}:${FORWORD_LISTEN_PORT}
    type: proxy" \
    | sed '1d'
}
