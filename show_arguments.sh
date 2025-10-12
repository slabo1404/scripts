#!/bin/bash

# Script print & save commnand line arguments in arguments.txt file

if [ $# -eq 0 ]; then
echo "There are no arguments"

exit 1
fi

echo $*
echo $* > arguments.txt

exit 0

