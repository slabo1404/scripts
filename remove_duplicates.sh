#!/bin/bash

# Script remove duplicates in file


if [[ $# -eq 1 ]] && [[ -f $1 ]]; then

	output=$(cat $1 | awk '{for(i=1;i<=NF;i++){if(!($i in a)){a[$i];print $i}}}' | paste -sd ' ')

	echo "$output"
	
	exit 0
else 
	echo "failed: pass the file in argument"
	exit 1
fi


