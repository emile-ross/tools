#!/usr/bin/env bash

if [ $# -lt  2 ] ;
then 
	echo "hi"
fi

#wc -l $(find . -name "*.$1") $(find . -name "*.$2")

for argument in "$@"
do
	echo $argument
done
