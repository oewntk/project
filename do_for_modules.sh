#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

source define_colors.sh

for m in $(./define_modules.sh); do
  echo -e "${Y}${m}${Z}"
  pushd "$m" > /dev/null || exit
  if ! eval "$1"; then
    echo -e "${R}failed${Z}"
    fi
  popd > /dev/null || exit
done