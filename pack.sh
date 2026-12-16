#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

set -Eeo pipefail

pushd oewn-tool >/dev/null
./pack_all.sh
popd >/dev/null

