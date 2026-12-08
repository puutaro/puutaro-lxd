#!/bin/bash

function set_keyboard(){
  echo "
      - content: |
          # KEYBOARD CONFIGURATION FILE
          # Consult the keyboard(5) manual page.
          XKBMODEL=\"jp106\"
          XKBLAYOUT=\"ja\"
          XKBVARIANT=\"\"
          XKBOPTIONS=\"\"
          BACKSPACE=\"guess\"
        path: /etc/default/keyboard
        owner: root:root
        permissions: '0775'" | sed '1d'
}
