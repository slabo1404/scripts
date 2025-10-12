#!/bin/bash

# Script show file's permissions and size in directory and subdirectories

dir=$1

find_files() {
	local directory=$1

	for file in $directory/*; do
		if [[ -d $file  ]]; then
			find_files "$file"
		else
			if [[ -f $file ]]; then
				echo "$(ls -lha $file | awk '{print $1, $3, $4, $5, $9}')"
			fi
		fi
	done
}

if [[ $# -ne 1 ]]; then
        echo "failed: no directory path argument"
	exit 1
else 
	find_files $dir
	exit 0
fi




