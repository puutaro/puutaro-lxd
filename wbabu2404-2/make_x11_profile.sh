#!/bin/bash

#gdriveをマウントしてバックアップする場合
#${HOME}/Desktop/share/gdrive/apol_mydrive/kitamura/dev/settings/lxd/c01_nest/home/grsync.service
#/etc/systemd/system/grsync.service
#sudo systemctl list-unit-files --type=service | grep grsync
#systemctl daemon-reload
#systemctl enable grsync.service
#sudo systemctl restart grsync
# lxc image list images: ubuntu amd64  --format yaml | grep 22
IMAGE_NAME="ubuntu:noble"
# "ubuntu-daily:jammy"
# "ubuntu:22.04"
# ubuntu:bd2ffb937c95633a28091e6efc42d6c7b1474ad8eea80d6ed8df800e44c6bfdd
HOST_USER="haumi"
CONTAINAER_NAME="ubabu"
GUEST_USER="xbabu"
FIX_IPV4_ADDRESS="10.49.148.6"
# "10.63.27.9"
FORWORD_LISTEN_PORT="50016"
HOST_FIX_IPV4_ADDRESS="192.168.0.6"
SOURCE_DIR_PATH=$(echo $(cd $(dirname $0) && pwd))
SOURCE_LXD_DIR_PATH=$(dirname ${SOURCE_DIR_PATH})
ROOT_HOME_DIR_PATH="/root"
ROOT_CONFIG_DIR_PATH="${ROOT_HOME_DIR_PATH}/.config"
# ROOT_GH_DIR_PATH="${ROOT_CONFIG_DIR_PATH}/gh"
HOST_HOME_DIR="/home/${HOST_USER}"
HOST_SHARE_DIR="${HOST_HOME_DIR}/デスクトップ/share"
GUEST_HOME_DIR="/home/${GUEST_USER}"
GUEST_SHARE_DIR="${GUEST_HOME_DIR}/Desktop/share"
CONFIG_PATH="${GUEST_HOME_DIR}/.config"
SUBLIME_PATH="${CONFIG_PATH}/sublime-text"
SUBLIME_USER_DIR_PATH="${CONFIG_PATH}/sublime-text/Packages/User"
SUBLIME_PREFERECE_FILE_NAME="Preferences.sublime-settings"
SUBLIME_KEY_MAP_FILE_NAME='Default (Linux).sublime-keymap'
SHARE_DIR='share'
GUEST_AFTER_SHARE_DIR_PATH="$(echo "${SOURCE_DIR_PATH}" | sed 's/.*'${SHARE_DIR}'\///')"
SOURCE_LXD_DIR_SETTING_PATH="${GUEST_SHARE_DIR}/${GUEST_AFTER_SHARE_DIR_PATH}"
SOURCE_SUBLIME_DIR_PATH="${SOURCE_LXD_DIR_SETTING_PATH}/editor/sublime-text"
SOURCE_HOME_DIR_PATH="${SOURCE_LXD_DIR_SETTING_PATH}/home"
SOURCE_OTHER_DIR_PATH="${SOURCE_LXD_DIR_SETTING_PATH}/other_file"
PROFILE_NAME=${CONTAINAER_NAME}
PYENV_ROOT="${GUEST_HOME_DIR}/.pyenv"
TARGET_USR_LOCAL_BIN_DIR="/usr/local/bin"
PYENV_PYCHON_COMMAND="${PYENV_ROOT}/versions/3.13.0/bin/python3.13"
echo "lxc stop ${CONTAINAER_NAME}"
lxc stop ${CONTAINAER_NAME}
echo "lxc delete ${CONTAINAER_NAME}"
lxc delete ${CONTAINAER_NAME}
exist_profile="$(lxc profile list | grep ${PROFILE_NAME})"
if [ -z "${exist_profile}" ]; then
  lxc profile create ${PROFILE_NAME}
fi
# INCLUDE
INCLUDE="${SOURCE_DIR_PATH}/include"
INCLUDE_CONFIG="${INCLUDE}/config"
. "${INCLUDE_CONFIG}/set_container_infra.sh"
CONFIG_USERDATA="${INCLUDE_CONFIG}/user_data"
. "${CONFIG_USERDATA}/set_user_config.sh"
USERDATA_WRITE_FILES="${CONFIG_USERDATA}/write_files"
. ${USERDATA_WRITE_FILES}/set_wake_service.sh
. ${USERDATA_WRITE_FILES}/set_keyboard.sh
USERDATA_PACKAGES="${CONFIG_USERDATA}/packages"
. "${USERDATA_PACKAGES}/install_package.sh"
USERDATA_DEVICES="${CONFIG_USERDATA}/devices"
. "${USERDATA_DEVICES}/set_x0.sh"
. "${USERDATA_DEVICES}/set_shared.sh"
. "${USERDATA_DEVICES}/port_forword_xrdp_in_local.sh"
. "${USERDATA_DEVICES}/eth0_set.sh"
. "${USERDATA_DEVICES}/kvm_set.sh"
. "${USERDATA_DEVICES}/set_kmsg_for_k8s.sh"
USERDATA_RUNCMD="${CONFIG_USERDATA}/runcmd"
RUNCMD_SETUP_PAKCAGE="${USERDATA_RUNCMD}/setting"
. ${RUNCMD_SETUP_PAKCAGE}/set_fix_ip_address.sh
. "${RUNCMD_SETUP_PAKCAGE}/add_smb_conf.sh"
. "${RUNCMD_SETUP_PAKCAGE}/enable_service.sh"
. "${RUNCMD_SETUP_PAKCAGE}/setup_sudoers.sh"
. "${RUNCMD_SETUP_PAKCAGE}/setup_pyenv.sh"
. "${RUNCMD_SETUP_PAKCAGE}/setup_chmod_chown_in_home.sh"
. "${RUNCMD_SETUP_PAKCAGE}/cp_such_directory_file.sh"
. "${RUNCMD_SETUP_PAKCAGE}/setup_laungage.sh"
. "${RUNCMD_SETUP_PAKCAGE}/setup_input.sh"
RUNCMD_INSTALL_PAKCAGE="${USERDATA_RUNCMD}/install"
. ${RUNCMD_INSTALL_PAKCAGE}/install_google_chrome.sh
. ${RUNCMD_INSTALL_PAKCAGE}/install_fzf_fd_rcs_difbk.sh
. ${RUNCMD_INSTALL_PAKCAGE}/install_docker_and_compose.sh
. ${RUNCMD_INSTALL_PAKCAGE}/install_vscode.sh
. ${RUNCMD_INSTALL_PAKCAGE}/install_sublime_text.sh
. ${RUNCMD_INSTALL_PAKCAGE}/install_libre_office.sh
. ${RUNCMD_INSTALL_PAKCAGE}/install_develop_tool.sh
. ${RUNCMD_INSTALL_PAKCAGE}/install_nemo.sh
. ${RUNCMD_INSTALL_PAKCAGE}/install_ansible.sh
. ${RUNCMD_INSTALL_PAKCAGE}/install_aws_package.sh
. ${RUNCMD_INSTALL_PAKCAGE}/install_extra_package.sh
. ${RUNCMD_INSTALL_PAKCAGE}/install_golang.sh
#raw.lxc: lxc.apparmor.profile=unconfined
# cat << EOF
lxc profile edit ${PROFILE_NAME} << EOF
config:
$(set_container_infra)
  user.user-data: |
$(set_user_config)
    package_update: true
    write_files:
$(set_wake_service)
$(set_keyboard)
    packages:
$(install_package)
    runcmd:
      - export HOME="${GUEST_HOME_DIR}"
      # - sudo bash -c "$(set_fix_ip_address)"
      # - sudo netplan apply
      - bash -c "$(setup_chmod_chown_in_home)"
$(add_smb_conf)
      - bash -c "$(cp_such_directory_file)"
      - bash -c "$(setup_chmod_chown_in_home)"
      - bash -c "$(install_develop_tool)"
      - bash -c "$(install_golang)"
      ##- bash -c "$(install_nemo)"
      - bash -c "$(enable_service)"
      - bash -c "$(setup_sudoers)"
      - bash -c "$(setup_pyenv)"
      - bash -c "$(install_ansible)"
      - bash -c "$(install_aws_package)"
      - su -c "$(install_fzf_fd_rcs_difbk)" - ${GUEST_USER}
      - bash -c "$(install_docker_and_compose)"
      - bash -c "$(install_vscode)"
      - bash -c "$(install_sublime_text)"
      - bash -c "$(install_google_chrome)"
      - bash -c "$(install_extra_package)"
      - bash -c "$(setup_chmod_chown_in_home)"
      - bash -c "$(setup_laungage)"
      - bash -c "$(setup_input)"
      - bash -c "$(setup_chmod_chown_in_home)"
    power_state:
      mode: reboot
      message: See you
      timeout: 10
description: GUI LXD profile
devices:
$(set_x0)
$(set_shared)
$(port_forword_xrdp_in_local)
$(eth0_set)
$(kvm_set)
$(set_kmsg_for_k8s)
name: ${PROFILE_NAME}
used_by: []
EOF
sleep 2 | pv
# exit 0
lxc launch "${IMAGE_NAME}" \
  --profile default \
  --profile ${PROFILE_NAME} \
  "${CONTAINAER_NAME}"
#lxc launch images:fcf68496f4b8e94eab187ec7a4540100d361641e9cae005ad4b80138ad87e266  --profile default --profile x11 "${CONTAINAER_NAME}"
#lxc launch images:ubuntu/20.04/cloud/amd64 --profile default --profile x11 "${CONTAINAER_NAME}"
#lxc network attach lxdbr0 "${CONTAINAER_NAME}" eth0 eth0
#lxc config device set "${CONTAINAER_NAME}" eth0 ipv4.address 192.168.0.17
#lxc config device add "${CONTAINAER_NAME}" ${GUEST_USER} disk source=${GUEST_SHARE_DIR}/lxd_sharetest/ path=${GUEST_SHARE_DIR}/${GUEST_USER}_kvm/fnj-ai-service-app
#lxc exec "${CONTAINAER_NAME}" -- mkdir -p ${GUEST_SHARE_DIR}/mnt
#lxc config set lxc.mount.entry: /home/${GUEST_USER}/ ${GUEST_SHARE_DIR}/mnt  none ro,bind 0 0
# lxc exec ubabu -- sudo --user xbabu --login sudo tail -f /var/log/cloud-init-output.log
# log
# lxc exec ubabu -- sudo --user xbabu --login /bin/bash
# sudo tail -f /var/log/cloud-init-output.log
# compact
# sudo bash /home/haumi/デスクトップ/share/haumi-gp/erma-haumi/Public/program/lxd/wbabu2404/make_x11_profile_ubabu.sh
# lxc exec ubabu -- sudo --user xbabu bash -c "sudo tail -f /var/log/cloud-init-output.log"
# bash /home/haumi/デスクトップ/share/haumi-gp/erma-haumi/Public/program/lxd/wbabu2404/make_x11_profile_ubabu.sh && sleep 5 && lxc exec ubabu -- sudo --user xbabu bash -c "sudo tail -f /var/log/cloud-init-output.log"
# sudo bash /home/xbabu/Desktop/share/shell/os_goods/open_linux/srcs/create_open_linux.sh
# lxc snapshot ubabu ubabu-cloud-init-ok
# lxc restore ubabu ubabu-cloud-init-ok
# lxc delete ubabu/ubabu-cloud-init-ok
