#!/bin/bash

echo "[FMT] $1"

echo "[MKDIR] $1/.config/$1"
mkdir -p $1/.config/$1

echo "[MV] $1/* -> $1/.config/$1"
mv $1/* $1/.config/$1

echo "[DONE]"
