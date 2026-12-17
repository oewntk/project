#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

set -Eeo pipefail

source define_build.sh

# O E W N

pushd oewn-tool >/dev/null || exit
./load_mysql.sh
popd >/dev/null || exit

# W N 3 1

read -p "Are you sure you want to load ${TAG31} to MySql? " -n 1 -r
echo    # (optional) move to a new line
echo -e "${Z}"
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${Y}mysql31${Z}"
    pushd oewn-tool >/dev/null || exit
    ./load31_mysql.sh
    popd >/dev/null || exit
fi
