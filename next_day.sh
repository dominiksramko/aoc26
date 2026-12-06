#!/bin/bash
max=0
for D in $(find ./solutions -mindepth 1 -maxdepth 1 -type d); do
    day=$(basename $D)
    [ "$day" -gt "$max" ] && max=$day
done
next_day=$((max + 1))
src_folder=solutions/0
dst_folder=solutions/$next_day
mkdir "$dst_folder"
for f in "$src_folder"/*; do
    cp "$f" "$dst_folder/$next_day.${f##*.}";
done
