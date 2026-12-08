#!/bin/bash

function install_fzf_fd_rcs_difbk(){
	echo "
	sudo apt install fd-find -y ;
	ln -s \$(which fdfind) ${TARGET_USR_LOCAL_BIN_DIR}/fd ;
	echo 'which fdfind \$(which fdfind)';
	sudo apt install ripgrep pandoc poppler-utils ffmpeg -y ; 
	wget -O - 'https://github.com/phiresky/ripgrep-all/releases/download/v0.9.6/ripgrep_all-v0.9.6-x86_64-unknown-linux-musl.tar.gz' | tar zxvf - && sudo mv ripgrep_all-v0.9.6-x86_64-unknown-linux-musl/rga* ${TARGET_USR_LOCAL_BIN_DIR} ;
	sudo apt-get install -y colordiff rcs ;
	cd \"${GUEST_HOME_DIR}\";
	git clone https://github.com/junegunn/fzf.git ${GUEST_HOME_DIR}/.fzf;
	yes | ${GUEST_HOME_DIR}/.fzf/install;
	echo '[ -f ~/.fzf.bash ] && source ~/.fzf.bash' >> ${GUEST_HOME_DIR}/.bashrc;
	curl https://raw.githubusercontent.com/puutaro/difbk/refs/heads/master/install.sh | bash; " \
	| tr -d '\n' | tr -d '\t'
}
