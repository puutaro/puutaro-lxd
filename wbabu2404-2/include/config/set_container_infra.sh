#!/bin/bash

function set_container_infra(){
	echo "
  security.privileged: \"true\"
  security.nesting: \"true\"
  environment.DISPLAY: :0
  environment.PULSE_SERVER: unix:${GUEST_HOME_DIR}/pulse-native
  environment.GTK_IM_MODULE: xim
  environment.QT_IM_MODULE: fcitx
  environment.XMODIFIERS: \"@im=fcitx\"
  environment.DefalutIMModule: fcitx
  environment.LANG: ja_JP.UTF-8
  environment.LC_ALL: ja_JP.UTF-8
  raw.idmap: \"both 1000 1000\"
  raw.lxc: lxc.apparmor.profile=unconfined
  linux.kernel_modules: ip_vs,ip_vs_rr,ip_vs_wrr,ip_vs_sh,ip_tables,ip6_tables,netlink_diag,nf_nat,overlay,br_netfilter" | sed '1d'
}
