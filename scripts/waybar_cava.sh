#!/usr/bin/env bash
bar="▁▂▃▄▅▆▇█"
dict="s/;//g;"
i=0
while [ $i -lt ${#bar} ]; do
    dict="${dict}s/$i/${bar:$i:1}/g;"
    i=$((i + 1))
done
cava -p ~/.config/cava/config | sed -u "$dict"
