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
	all_files+=$'\n'
done

echo $all_files
for file in $all_files; do
	if [ -f "$file" ]; then
		line_count=$(wc -l < "$file")
		total_lines=$((total_lines + line_count))
	else
		echo "File $file does not exist."
	fi
done
