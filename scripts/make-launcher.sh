#!/data/data/com.termux/files/usr/bin/bash
NAME="$1"; CMD="$2"
[ -z "$CMD" ] && echo "usage: $0 <Name> <container-command>" && exit 1
SLUG=$(echo "$NAME" | tr ' ' '-' | tr 'A-Z' 'a-z')
mkdir -p "$HOME/.local/share/applications" "$HOME/Desktop"
cat > "$HOME/.local/share/applications/$SLUG-gpu.desktop" <<EOF
[Desktop Entry]
Name=$NAME (GPU)
Exec=proot-distro login ubuntu --shared-tmp -- env DISPLAY=:0 GALLIUM_DRIVER=virpipe $CMD
Icon=applications-engineering
Terminal=false
Type=Application
EOF
cp "$HOME/.local/share/applications/$SLUG-gpu.desktop" "$HOME/Desktop/"
chmod +x "$HOME/Desktop/$SLUG-gpu.desktop" "$HOME/.local/share/applications/$SLUG-gpu.desktop"
echo "Done. Desktop icon: right-click -> Allow Launching"
