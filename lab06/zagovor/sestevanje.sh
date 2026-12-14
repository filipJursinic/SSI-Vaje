#!/bin/bash
echo "Vnesi 5 števil: "
i=0
stevilo=0
vsota=0
povprecje=0
while [ $i -ne 5 ]
do
	read stevilo
	vsota=$((vsota + stevilo))
	i=$((i + 1))
done

povprecje=$((vsota / 5))
echo "Vsota: $vsota" >> rezultat.txt
echo "Povprečje: $povprecje" >> rezultat.txt
