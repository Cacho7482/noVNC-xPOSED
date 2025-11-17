
#!/data/data/com.termux/files/usr/bin/bash

#Vars
XFCENative="pkg install xfce4"
Cloudflared="pkg install cloudflared"
noVNC="git clone https://github.com/novnc/noVNC.git"
TigerVNC="pkg install tigervnc"

#Menu
show_menu() {
    cat <<MENU
Seleccione una opción:
  1) XCFE4 Native
  2) Cloudflared
  3) noVNC
  4) TigerVNC
  q) Salir
MENU
}

#Menu Loop
while true; do
    show_menu
    read -rp "What do you want to install?" choice
    case "$choice" in
        1) wimg="$XFCENative" ;;
        2) wimg="$Cloudflared" ;;
        3) wimg="$noVNC" ;;
        4) wimg="$TigerVNC" ;;
        q|Q) echo "Saliendo."; exit 0 ;;
        *) echo "Opción inválida. Intente 1-4 o q."; continue ;;
    esac
	eval "$wimg"
done
