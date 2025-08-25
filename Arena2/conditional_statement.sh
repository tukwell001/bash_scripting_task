#!/bin/bash



ls -alFILE="$1"

if [ -e "$FILE" ]; then
  echo "File: '$FILE' exist"

  if [ -f "$FILE" ]; then
    echo "It's a regular file."
  else
    echo "Warning: It's not a regular file (e.g., could be a directory or special file)."
  fi

  # Check readability
  if [ -r "$FILE" ]; then
    echo "Readable"
  else
    echo "Not Readable"
  fi

  # Check writability
  if [ -w "$FILE" ]; then
    echo "Writable"
  else
    echo "Not Writable"
  fi

  # Check executability
  if [ -x "$FILE" ]; then
    echo "Executable"
  else
    echo "Not Executable"
  fi

else
  echo "File '$FILE' does not exist."
fi



