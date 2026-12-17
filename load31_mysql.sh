#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

set -Eeo pipefail

pushd oewn-tool >/dev/null || exit
./load31_mysql.sh
popd >/dev/null || exit
