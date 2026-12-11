#!/bin/bash

echo " [BACKUP] $1"
# Back up files
rm -rf $1.backup # Make sure the backup doesn't exist
mv $1 $1.backup

echo " [UNFMT] $1"
cp -r $1.backup/.config/$1 .

echo "done."
