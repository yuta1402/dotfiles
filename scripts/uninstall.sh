#!/usr/bin/env bash

set -eu

remove()
{
    echo "Removing ${1}"
    rm -rf "${2}"
}

echo "Removing mise"
mise implode --yes

remove "sheldon" "${HOME}/bin/sheldon"
remove "venv" "${HOME}/.venv"
