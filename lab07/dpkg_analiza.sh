#!/bin/bash

since=$(date -d '7 days ago' '+%Y-%m-%d')

echo "Paketi, nameščeni ali posodobljeni od $since:"
sudo awk -v since="$since" '
  $1 >= since && ($3 == "install" || $3 == "upgrade") { print }
' /var/log/dpkg.log
