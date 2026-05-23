#!/bin/bash
# Query HAProxy stats via socket
SOCKET="/run/haproxy/admin.sock"
echo "show stat" | socat "$SOCKET" - |     awk -F',' 'NR>1 && $1!="global" && $1!="stats" {printf "%-20s %-15s %s\n", $1, $2, $18}'
