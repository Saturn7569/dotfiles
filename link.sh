#!/bin/bash

if [ -e $1 ]; then
    echo " [LINK] $1 -> $HOME/.config/$1"
    ln -s $(pwd)/$1 $HOME/.config/$1
fi

echo "done."
