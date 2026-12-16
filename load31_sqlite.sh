#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

set -Eeo pipefail

source define_build.sh

# C O L O R S

source define_colors.sh

# F I L E S

sqlite=wn-${TAG31}-sqlite-${BUILD}.sqlite
sqlitezip=${sqlite}.zip

# M A I N

echo -e "${Y}load ${TAG31}${Z}"

pushd oewn-grind_wndb2sql/sql31 >/dev/null
echo -e "${M}wndb2sql/sql31${Z}"

rm -fR temp-sqlite/*
unzip -q wn-"${TAG31}"-sqlite-"${BUILD}".zip -d temp-sqlite

  pushd temp-sqlite >/dev/null
  sed -i -r 's/sqlite3 (.*)$/sqlite3 -bail \1 2>>LOG || echo -e "${R}FAILED ${sqlfile}${Z}"/g' restore-sqlite.sh 
  chmod +x restore-sqlite.sh
  sed -i -r 's/CREATE UNIQUE INDEX `uk_senses_sensekey`/CREATE INDEX `uk_senses_sensekey`/g' sql/sqlite/index/senses-index.sql
  ./restore-sqlite.sh -y -d "${sqlite}"

  zip "${sqlitezip}" "${sqlite}"

  mv "${sqlite}" ../
  mv "${sqlitezip}" ../

  popd >/dev/null

  T=${G}
  [ -e "${sqlite}" ] || T=${R}
  echo -e "${T}${sqlite}${Z}"
  
  T=${G}
  [ -e "${sqlitezip}" ] || T=${R}
  echo -e "${T}${sqlitezip}${Z}"

popd >/dev/null
