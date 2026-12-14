#!/bin/bash
echo "Vnesi željeno število datotek: "
read stDatotek
mkdir -p Test

for ((i=1; i<=stDatotek; i++))
do
	date +%Y-%m-%d > "Test/file${i}.txt"
done

ls Test > seznam.txt
