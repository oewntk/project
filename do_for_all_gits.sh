#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

#set -Eeo pipefail

source define_colors.sh

source define_gits.sh

for d in ${modules}; do 
	m=${d#oewn-}
	echo -e "${Y}${m}${Z}"
	pushd "${d}" > /dev/null || exit
	l="git $*"
	eval "$l"
	popd > /dev/null || exit
done

# ${m} is instantiated as module name
# ${m} must be protected by single quotes on the command line
#./git_all.sh remote set-url origin 'https://oewntk@github.com/oewntk/${m}.git'