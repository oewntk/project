#!/bin/bash

#
# Copyright (c) 2024. Bernard Bou.
#

source define_colors.sh

function confirm() {
    echo -en "${W}${E}${1}${Z}${ZE}"
    read -p " ?> " -n 1 -r
    echo -e "${Z}"
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        return 0
    fi
    return 1
}

function confirm_or_exit() {
    if ! confirm "${1}"; then
        exit 1
    fi
}

