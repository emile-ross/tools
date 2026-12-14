#!/usr/bin/env bash


all_files=""
total_lines=0

for extention in $@ ; do
	all_files+=$(find . -name "*.$extention")
	total_lines=$((total_lines + line_count))
done

wc -l $all_files

echo "Total lines in all files: $total_lines"
