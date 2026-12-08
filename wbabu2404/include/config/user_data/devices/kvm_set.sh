#!/bin/bash


kvm_set(){
    echo "
  kvm:
    path: /dev/kvm
    type: unix-char" \
    | sed '1d'
}
