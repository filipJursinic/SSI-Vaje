#!/bin/bash

uporabnik="$1"
datum=$(date '+%Y-%m-%d %H:%M:%S')
mkdir -p "/root/backup/operational/$uporabnik"
rsync -a "/home/$uporabnik/" "/root/backup/operational/$uporabnik/"
echo "$datum  $uporabnik  /home/$uporabnik -> /root/backup/operational/$uporabnik" >> /root/backup/log.txt
