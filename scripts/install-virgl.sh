#!/data/data/com.termux/files/usr/bin/bash
set -e
pkg install -y virglrenderer-android mesa-demos
grep -q virgl_test_server_android ~/.bashrc || echo 'pgrep -f virgl_test_server_android >/dev/null || nohup virgl_test_server_android --angle-gl >/dev/null 2>&1 &' >> ~/.bashrc
echo "OK. Now run: bash start-virgl.sh"
