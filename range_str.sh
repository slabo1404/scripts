#!/bin/bash

read -p "Enter string: " str
read -p "Enter lower index: " lower
read -p "Enter upper uppex: " upper
read -p "Should delete substring in range (1: true, other: false): " should_delete

max_count=$(echo $str | wc -c )

if [[ -z $str ]]; then
	echo "failed: string shouldn't be empty"
	exit 1
elif [[ -z $lower ]] || [[ -z $upper ]]; then
	echo "failed: indices should be numbers"
	exit 1
elif [[ $lower -eq $upper ]]; then
	echo "failed: indices shoudn't be equal"
	exit 1
elif [[ $lower -lt 1 ]] || [[ $upper -gt $(( $max_count-1 )) ]]; then
	echo "failed: indices out of string range (1-$(( $max_count -1 )))"
	exit 1
else
	result=$(echo $str | cut -c $lower-$upper)

	if [[ $should_delete -eq 1 ]]; then
		filter="s/$result//g"
		result=$(echo $str | sed "$filter")
	fi

	echo "success: output = $result"
	exit 0
fi
