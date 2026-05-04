#!/bin/bash

echo "Vvedite imya faila dlya chtemiya:"
read filename

if [ -f "$filename" ]; then
	cat "$filename" > output.txt
	echo "Soderjymoe zapisano v output.txt" >&2
	exit 0
else
	echo "Oshibka:faila $filename ne naiden" >&2
	exit 1
fi
