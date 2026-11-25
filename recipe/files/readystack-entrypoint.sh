#!/bin/sh
# ReadyStack syncthing entrypoint. Upstream leaves the web GUI (bound to 0.0.0.0:8384 here, as in upstream's
# own image) without any login until someone sets one, so anyone who can reach the port operates the node.
# On first start (no config.xml yet), set GUI credentials with syncthing's own `generate`: SYNCTHING_GUI_USER
# (default admin) and SYNCTHING_GUI_PASSWORD, or a generated password written ONLY to
# $STHOMEDIR/initial_gui_password (mode 600). An existing config is never touched.
set -e
H="${STHOMEDIR:-/var/syncthing/config}"
if [ ! -f "$H/config.xml" ]; then
  PW="${SYNCTHING_GUI_PASSWORD:-}"
  if [ -z "$PW" ]; then
    PW="$(head -c 18 /dev/urandom | base64 | tr -dc 'A-Za-z0-9')"
    mkdir -p "$H"
    ( umask 077; printf '%s\n' "$PW" > "$H/initial_gui_password" )
    echo "syncthing: SYNCTHING_GUI_PASSWORD not set; generated the GUI password into $H/initial_gui_password (user ${SYNCTHING_GUI_USER:-admin})"
  fi
  printf '%s\n' "$PW" | STNOPORTPROBING=1 syncthing generate --gui-user="${SYNCTHING_GUI_USER:-admin}" --gui-password=- >/dev/null
  unset PW
fi
exec syncthing "$@"
