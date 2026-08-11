#!/data/data/com.termux/files/usr/bin/bash
pkill -f virgl_test_server_android 2>/dev/null
sleep 1
nohup virgl_test_server_android --angle-gl >/dev/null 2>&1 &
echo "virgl server (ANGLE) started, pid $!"
