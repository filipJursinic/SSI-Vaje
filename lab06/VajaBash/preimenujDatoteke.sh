#!bin/bash

cd VajaBash

for f in file*.txt
do
	mv "$f" "${f%.txt}_old.txt"
done
cd..
