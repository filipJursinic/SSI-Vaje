#!/bin/bash
files=$(grep "old" seznam_datotek.txt)

> povprecna_dolzina.txt
total=0
count=0

for f in $files
do
    len=$(wc -m < "VajaBash/$f")
    echo "$f $len" >> povprecna_dolzina.txt
    total=$((total + len))
    count=$((count + 1))
done

if [ $count -gt 0 ]; then
    avg=$((total / count))
    echo "Povprečna dolžina: $avg" >> povprecna_dolzina.txt
fi
