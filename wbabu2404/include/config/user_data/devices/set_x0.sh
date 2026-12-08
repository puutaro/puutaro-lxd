#!/bin/bash

function set_x0(){
	echo "
  X0:
    bind: container
    connect: unix:@/tmp/.X11-unix/X0 #xrdp X10
    listen: unix:@/tmp/.X11-unix/X0
    security.gid: "1000"
    security.uid: "1000"
    type: proxy" | sed '1d'
}
