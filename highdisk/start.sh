#!/bin/bash

# Directory to create files (change as needed)
TARGET_DIR="/home/fallocate_test"
mkdir -p "$TARGET_DIR"

cd "$TARGET_DIR" || exit 1

for SIZE in 1G 2G 3G 4G 5G; do
  FILE="file$SIZE"
  echo "Creating $FILE ..."
  fallocate -l "$SIZE" "$FILE"
done

echo "All files created in $TARGET_DIR:"
ls -lh "$TARGET_DIR"

