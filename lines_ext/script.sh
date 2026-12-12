#!/usr/bin/env bash

if [ $# -lt  2 ] ;
then 
	echo "hi"
fi

#wc -l $(find . -name "*.$1") $(find . -name "*.$2")

all_files=""

for argument in "$@"
do
	all_files+="$argument"
	echo -e "\n" >> $all_files
done

echo $all_files
