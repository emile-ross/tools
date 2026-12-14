#!/usr/bin/env bash

for extention in $@ ; do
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
