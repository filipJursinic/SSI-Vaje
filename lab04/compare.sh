#!/bin/bash

echo "Vnesi prvo število: " && read a
echo "Vnesi drugo število: " && read b

if [ $a -gt $b ]; then
	echo "Prvo število je večje"
else
	echo "Drugo število je večje ali enako"
fi
