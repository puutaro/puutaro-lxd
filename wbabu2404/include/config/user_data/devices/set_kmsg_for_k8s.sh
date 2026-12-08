#!/bin/bash


set_kmsg_for_k8s(){
    echo "
  kmsg:
    path: /dev/kmsg
    type: unix-char
    source: /dev/kmsg" \
    | sed '1d'
}
