#!/bin/bash

#Script rename file name (add timestamp for .log files) & (add hash for .ru files)

find / -name "*.log" | sed "p;s:.log:_$(date +%d.%m.%Y).log:g" | xargs -n2 mv
find / -name "*.ru" | sed 'p;s:.ru:_633bd663cee675de988d236831b4f27815f5eef8.ru:g' | xargs -n2 mv

exit 0
