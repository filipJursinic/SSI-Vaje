#!/bin/bash

tip="${1:-daily}"
datum=$(date '+%Y-%m-%d %H:%M:%S')
mkdir -p "/root/backup/web/$tip"
rsync -a /var/www/ "/root/backup/web/$tip/"
echo "$datum  $tip  /var/www -> /root/backup/web/$tip" >> /root/backup/log.txt
