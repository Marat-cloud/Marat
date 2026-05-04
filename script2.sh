#!/bin/bash

read -p "Vvedite URL:" url

regex='^(https?|ftp)://[A-Za-z0-9.-]+\.[A-Za-z]{2,}(/.*)?$'

if [[ $url =~ $regex ]]; then
	echo "URL korrekten"
	exit 0
else
	echo "Oshibka: nevernyi format URL" >&2
	exit 1
fi
