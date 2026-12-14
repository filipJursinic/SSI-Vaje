#!/bin/bash

fakulteta() {
	if [ $1 -le 1 ]; then
		echo 1
	else
		local prev=$(fakulteta $(( $1 - 1 )))
		echo $(( $1 * prev))
	fi
}

echo "Vnesi število: "
read num

rezultat=$(fakulteta $num)
echo "Fakulteta od $num je: $rezultat"

