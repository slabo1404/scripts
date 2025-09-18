#!/bin/bash

# Script cleans apt cache

date=$(date)

sudo apt autoclean
echo
echo "$date"
echo "Apt manager cache was cleaned successfully!"
echo

exit 0
