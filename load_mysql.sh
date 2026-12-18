#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

set -Eeo pipefail

source define_build.sh
source define_confirm.sh

# O E W N

if confirm "Are you sure you want to load OEWN-${TAG} to MySql? "; then
  pushd oewn-tool >/dev/null || exit
  ./load_mysql.sh
  popd >/dev/null || exit
fi

# W N 3 1

if confirm "Are you sure you want to load WN-${TAG31} to MySql? "; then
  pushd oewn-tool >/dev/null || exit
  ./load31_mysql.sh
  popd >/dev/null || exit
fi