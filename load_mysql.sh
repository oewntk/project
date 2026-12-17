#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

set -Eeo pipefail

source define_build.sh
source define_confirm.sh

# O E W N

pushd oewn-tool >/dev/null || exit
./load_mysql.sh
popd >/dev/null || exit

# W N 3 1

confirm_or_exit "Are you sure you want to load ${TAG31} to MySql? " -n 1 -r

pushd oewn-tool >/dev/null || exit
./load31_mysql.sh
popd >/dev/null || exit
