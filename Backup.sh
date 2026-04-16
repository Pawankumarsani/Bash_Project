#!/bin/bash

#In this script we are trying to copy all txt file into a BACKUP Folder.


#source directory
src_dir="/home/vboxuser/Downloads"

#destination directory
dst_dir="/home/vboxuser/backup"

#check if source directory exists
if [[ -d "$src_dir" ]]; then
 echo "source directory exists: $src_dir"
else
 echo "source directory not found: $src_dir"
 exit 1
fi

#check text files
txt_count=$(find "$src_dir" -maxdepth 1 -name "*.txt" -type f | wc -l)
echo "found $txt_count .txt files"
if [ $txt_count -eq 0 ]; then
    echo "no .txt files found!"
    echo""
    echo "files in directory:"
    ls "$src_dir"
    exit 1
fi

#create destination directory
mkdir -p "$dst_dir"
if [ $? -eq 0 ]; then
    echo "destination created: $dst_dir"
else
    echo "failed to create destination"
    exit 1
fi

#copy all txt file
cp -v "$src_dir"/*.txt "$dst_dir" 2>&1

#check if copy was successful
if [ $? -eq 0 ]; then
  echo "All .txt files copied to $dst_dir"
  ls -la "$dst_dir"
else
  echo "no .txt files found or copy failed."
  exit 1
fi


