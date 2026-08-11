# mali-gpu-bridge

Hardware 3D acceleration for Linux containers on Android devices with Mali GPUs
(Unisoc, MediaTek, Exynos). Yes, on a $100 tablet.

The community dogma said: Mali = llvmpipe (CPU rendering) only.
This repo is a proven recipe that bridges the Android Mali driver into a
proot Linux container via virglrenderer + ANGLE: 100+ FPS OpenGL, smooth CAD.

## Tested hardware
- OSCAL Pad 100 (~$100 tablet)
- SoC: Unisoc T6xx, GPU: Mali-G57
- Stack: Termux + Termux:X11 + proot-distro (Ubuntu) + XFCE via DroidDesk
- Results: glxgears 106-115 FPS through the bridge; FreeCAD rotates
  parametric assemblies as fast as on a desktop PC

## How it works
Android vendor GLES (Mali) <- virgl_test_server_android --angle-gl
  <- shared /tmp socket <- Mesa "virpipe" driver inside the container

## Requirements
- Termux (F-Droid), Termux:X11, proot-distro with Ubuntu/Debian
- Desktop: any; we recommend DroidDesk:
  https://github.com/orailnoor/DroidDesk

## Quick start
    pkg install git
    git clone https://github.com/andrewkozzz-cloud/Mali-gpu-bridge.git
    bash mali-gpu-bridge/scripts/install-virgl.sh
    bash mali-gpu-bridge/scripts/start-virgl.sh
    proot-distro login ubuntu --shared-tmp
    export DISPLAY=:0
    GALLIUM_DRIVER=virpipe glxgears

## Use GPU in your apps
- Per app: `GALLIUM_DRIVER=virpipe <app>`
- Global (inside container): `echo 'export GALLIUM_DRIVER=virpipe' >> /root/.bashrc`
- Desktop icon for any app:
  `bash scripts/make-launcher.sh "FreeCAD" "/path/to/AppRun"`

## Known issues
- glxinfo may crash (X_GetImage BadMatch). Use glxgears or real apps.
- Continuous rendering (glxgears for minutes) may eventually drop the
  connection: Mali lacks fence-sync export. Restart the server.
  On-demand rendering (CAD, desktop, WebGL) is stable.
- Fallback for stubborn apps: `GALLIUM_DRIVER=llvmpipe`

## Credits
- DroidDesk (desktop stack): https://github.com/orailnoor/DroidDesk
- virgl guide by ivonblog: https://ivonblog.com/en-us/posts/termux-virglrenderer/
- Termux, proot-distro, virglrenderer, Mesa

## License
MIT - take it, use it, share it.
