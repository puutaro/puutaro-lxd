#!/bin/bash


eth0_set(){
    echo "
  eth0:
    ipv4.address: "${FIX_IPV4_ADDRESS}"
    nictype: bridged
    parent: lxdbr0
    type: nic" \
    | sed '1d'
}
