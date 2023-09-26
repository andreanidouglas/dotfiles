#!/bin/sh
set -x

for f in X bash nvim openbox git terminator zsh
do
	sh $f/main.sh
	echo "$f [OK]"
done

