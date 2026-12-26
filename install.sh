#!/bin/bash
# Foreach directory, run `cd <directory_name>` and then `ollama create <directory_name> -f .\Modelfile`
for dir in */ ; do
    echo "#### Creating model: $dir ####"
    (cd "$dir" && ollama create "${dir%/}" -f ./Modelfile)
    echo ""
done