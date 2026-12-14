#!/bin/bash
sum=0
count=0
grade=1
echo "Vnašak ocene (0 za konec): "
while [ $grade -ne 0 ]
do
	read grade
	if [ $grade -ne 0 ]; then
		sum=$((sum+grade))
		count=$((count+1))
	fi
done

if [ $count -gt 0 ]; then
	echo "Povprečna ocena: $((sum / count))"
else
	echo "Ni vnešenih ocen."
fi
