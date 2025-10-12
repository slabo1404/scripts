#!/bin/bash

# Script show all file names with specified extension in directory & save content in the file

file=$1
dir=$2
ext=$3

if [[ $# -ne 3 ]]; then
        echo "failed: number of arguments in script should be equal 3"
	exit 1
else
	find $dir -name "*$ext" -printf '%f\n' > $file
	line_count=$(sed -n $= $file)
	
	if [[ $line_count -eq 0 ]]; then
		echo "failed: nothing was found"
		exit 1
	fi
	
	echo "$file was updated successfully"	
	exit 0
fi
