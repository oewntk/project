#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

set -Eeo pipefail

source define_colors.sh

for m in grind_yaml2wndb grind_wndb2sql grind_yaml2ser grind_yaml2sql grind_yaml2plus tool server client; do
  echo -e "${M}${m}${Z}"
  pushd oewn-${m} > /dev/null
  ./dependency_graph.sh
  popd > /dev/null
done
