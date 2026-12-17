#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

set -Eeo pipefail

source define_build.sh

# O E W N

pushd oewn-tool >/dev/null || exit
./load_sqlite.sh
popd >/dev/null || exit

# W N 3 1

read -p "Are you sure you want to load ${TAG31} to Sqlite? " -n 1 -r
echo    # (optional) move to a new line
echo -e "${Z}"
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${Y}sqlite31${Z}"
    pushd oewn-tool >/dev/null || exit
    ./load31_sqlite.sh
    popd >/dev/null || exit
fi

