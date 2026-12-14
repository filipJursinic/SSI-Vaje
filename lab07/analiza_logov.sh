#!/bin/bash
echo "=== Napake v zadnjih 100 vrsticah syslog ==="
sudo tail -n 100 /var/log/syslog | grep -Ei 'error|fail'
echo "Število: $(sudo tail -n 100 /var/log/syslog | grep -Eic 'error|fail')"

echo "=== Napake v zadnjih 100 vrsticah auth.log ==="
sudo tail -n 100 /var/log/auth.log | grep -Ei 'error|fail'
echo "Število: $(sudo tail -n 100 /var/log/auth.log | grep -Eic 'error|fail')"

echo "=== Neuspele prijave v auth.log ==="
sudo grep -Ei 'failed password|authentication failure' /var/log/auth.log
echo "Število: $(sudo grep -Eic 'failed password|authentication failure' /var/log/auth.log)"

echo "=== Zadnjih 50 sporočil dmesg o napravah ==="
sudo dmesg | grep -Ei 'usb|device|attached|removed|detect' | tail -n 50
