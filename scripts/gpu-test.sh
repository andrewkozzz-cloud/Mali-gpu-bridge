#!/data/data/com.termux/files/usr/bin/bash
echo "Run glxgears through the bridge. 100+ FPS = GPU works. Ctrl+C to stop."
proot-distro login ubuntu --shared-tmp -- env DISPLAY=:0 GALLIUM_DRIVER=virpipe glxgears
