#!/bin/bash

if [ -e $HOME/.config/$1 ]; then
    echo " [UNLINK] $1"
    rm $HOME/.config/$1
fi

echo "done."
