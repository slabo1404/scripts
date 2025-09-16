#!/bin/bash

# Script cut string with range indicies

read -p "Enter string: " str
read -p "Enter start index: " start
read -p "Enter end index: " end
read -p "Should delete substring in range (1: true, other: false): " should_delete

max_count=$(echo $str | wc -c )
regex='^[+]?[0-9]+$'

if [[ -z $str ]]; then
	echo "failed: string shouldn't be empty"
	exit 1
elif ! [[ $start =~ $regex ]] || ! [[ $end =~ $regex ]]; then
	echo "failed: indices should be positive numbers"
	exit 1
elif [[ $start -gt $end ]]; then
	echo "start index shouldn't be more than end index"
	exit 1
elif [[ $start -eq $end ]]; then
	echo "failed: indices shouldn't be equal"
	exit 1
elif [[ $start -lt 1 ]] || [[ $end -gt $(( $max_count-1 )) ]]; then
	echo "failed: indices out of string range (1-$(( $max_count -1 )))"
	exit 1
else
	result=$(echo $str | cut -c $start-$end)

	if [[ $should_delete -eq 1 ]]; then
		filter="s/$result//g"
		result=$(echo $str | sed "$filter")
	fi

	echo "success: output = $result"
	exit 0
fi
