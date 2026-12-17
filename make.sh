#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

set -Eeo pipefail
on_err() {
  local exit_code=$?
  local line_no=${BASH_LINENO[0]}
  echo "Error on line $line_no (exit code: $exit_code)."
}
trap on_err ERR

source define_confirm.sh

function switch_branch() {
	GITDIR="${OEWN_FORK}"
	local branch="$1"
	echo -e "Switching to ${bY}${K}${branch}${Z} branch."
        confirm_or_exit "Are you sure you want to use this branch"
       	pushd "$GITDIR" >/dev/null || exit
	git checkout "$branch"
	popd >/dev/null || exit
}

plus_branch="$1"
base_branch="$2"

from=initial
case "$from" in
        initial)
                ;&
                
        grind|grind_plus)
                echo -e "${Y}grind plus${Z}"
                switch_branch "$plus_branch"
                pushd oewn-tool >/dev/null || exit
                ./run_grind_plus.sh
                popd >/dev/null || exit
                ;&
        grind_base) 
                echo -e "${Y}grind base${Z}"
                switch_branch "$base_branch"
                pushd oewn-tool >/dev/null || exit
                ./run_grind_base.sh
                popd >/dev/null || exit
                ;&
           
        nids|nids_plus)  
                echo -e "${Y}nids plus${Z}"
                switch_branch "$plus_branch"
                pushd oewn-tool >/dev/null || exit
                ./run_nids_plus.sh
                popd >/dev/null || exit
                ;&
        nids_base)  
                echo -e "${Y}nids base${Z}"
                switch_branch "$base_branch"
                pushd oewn-tool >/dev/null || exit
                ./run_nids_base.sh
                popd >/dev/null || exit
                ;&

        pack)
                echo -e "${Y}pack${Z}"
                pushd oewn-tool >/dev/null
                ./pack_all.sh
                popd >/dev/null
                ;&

        load|load_sqlite) ./load_sqlite.sh
                ;&

        load_mysql) ./load_mysql.sh
                ;&

        end) 
                ;;
esac

