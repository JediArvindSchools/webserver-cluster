#!/bin/bash

dnf install -y epel-release || true
dnf install -y busybox

mkdir -p /home/ec2-user
cat <<EOF > /home/ec2-user/index.html
<h1>Hello, World</h1>
<p>DB Address: ${db_address}</p>
<p>DB Port: ${db_port}</p>
EOF

chown ec2-user:ec2-user /home/ec2-user/index.html

nohup python3 -m http.server "${server_port}" --directory /home/ec2-user >/var/log/web-server.log 2>&1 &