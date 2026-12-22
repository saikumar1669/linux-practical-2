#!/bin/bash
source_dir="files"
backup_dir="backup"
count=0

mkdir -p "$backup_dir"

for file in "$source_dir"/*; do
    if [[ "$file" == *.txt ]]; then
        cp "$file" "$backup_dir"/
        echo "Copied: $file"
        count=$((count + 1))
    else
        echo "Skipped: $file"
    fi
done

echo "Total files copied: $count"
