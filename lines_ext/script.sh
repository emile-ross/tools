#!/usr/bin/env bash

all_extentions=""

for argument in "$@" ; do
	all_extentions+="$argument"
	all_extentions+=$'\n'
done

echo "$all_extentions"

for extention in $all_extentions ; do
	if [ -f "$extention" ] ; then
		echo "Counting lines in $extention..."
		line_count=$(wc -l < "$extention")
		echo "Line count for $extention: $line_count"
		total_lines=$((total_lines + line_count))
	else
		echo "File $extention does not exist."
	fi
done

echo "Total lines in all files: $total_lines"
