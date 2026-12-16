#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

set -Eeo pipefail

source define_build.sh

# C O L O R S

source define_colors.sh

# M A I N

echo -e "${Y}load ${TAG31}${Z}"

pushd oewn-grind_wndb2sql/sql31 >/dev/null
echo -e "${M}wndb2sql/sql31${Z}"

rm -fR temp-mysql/*
unzip -q wn-"${TAG31}"-mysql-"${BUILD}".zip -d temp-mysql

pushd temp-mysql >/dev/null
  chmod +x restore-mysql.sh
  echo -e "${Y}mysql ${TAG31}${Z}"
  ./restore-mysql.sh -y -d wn31
popd >/dev/null

popd >/dev/null
