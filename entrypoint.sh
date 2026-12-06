#!/bin/bash
declare -A languages=(
    ["cs"]="csc -nologo _basename_.cs && mono _basename_.exe"
    ["dart"]="dart _basename_.dart"
    ["go"]="go run _basename_.go"
    ["js"]="node _basename_.js"
    ["php"]="php84 _basename_.php"
    ["py"]="python _basename_.py"
)
for D in $(find /solutions -mindepth 1 -maxdepth 1 -type d); do
    day=$(basename $D)
    cd $D
    echo "=====DAY $day====="
    for language in "${!languages[@]}"; do

        filename="$D/$day.$language"
        basename="${filename%.*}"
        command="${languages[$language]//_basename_/$basename}"
        if [ -f $filename ]; then
            echo -n "[$language] ";
            eval "$command"
        else
            echo "[$language] file not found :("
        fi
    done
    echo -e "\n\n"
done
