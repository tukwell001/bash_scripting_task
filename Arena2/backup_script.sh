#!/bin/bash


# Exit immediately if a command exits with a non-zero status
set -e

# Assign positional arguments to descriptive variables
SRC_DIR="$1"
BACKUP_DIR="$2"

# Check that source directory exists
if [[ ! -d "$SRC_DIR" ]]; then
  echo "Error: Source directory '$SRC_DIR' does not exist."
  exit 1
fi

# Create backup directory if it doesn't exist (including parent directories)
mkdir -p "$BACKUP_DIR"

# Copy all .txt files (if any) from source to backup directory
shopt -s nullglob
txt_files=("$SRC_DIR"/*.txt)
if [[ ${#txt_files[@]} -gt 0 ]]; then
  cp -v "${txt_files[@]}" "$BACKUP_DIR"/
  echo "Copied ${#txt_files[@]} .txt file(s) from '$SRC_DIR' to '$BACKUP_DIR'."
else
  echo "No .txt files found in '$SRC_DIR'."
fi
