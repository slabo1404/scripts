#!/bin/bash

# Script changes file extension

file=$1
ext=$2

if [[ $# -ne 2 ]]; then
        echo "failed: number of arguments in script should be equal 2"
	exit 1
elif [[ $ext = "." ]] || [[ -z $ext ]]; then
	echo "failed: extension can't be like a dot or empty string"
	exit 1
elif [[ -f $file ]]; then
	file_name="${file%.*}"
	real_path=$(realpath $file)
	dir_name=$(dirname $real_path)
	dot=""

	# empty extension warning
	if [[ $file != *.* ]]; then
		echo "warning: file doesn't contain default extension"
	fi

	# dot verification
	if [[ $ext  != .* ]]; then	
		dot="."
	fi

	new_file=$file_name$dot$ext
	mv -i $real_path $dir_name/$new_file
	echo "success: new file name is $new_file"
	exit 0
else 
	echo "failed: file $file does't exit"
	exit 1
fi
