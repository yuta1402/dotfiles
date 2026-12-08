#!/usr/bin/env bash

set -euo pipefail

PREFIX="${HOME}/.venv"
VENV_NAME="nvim-python3"
VENV_PATH="${PREFIX}/${VENV_NAME}"
MISE="${HOME}/bin/mise"

if [ -d "${VENV_PATH}" ]; then
    echo "${VENV_PATH} is already installed"
    exit 0
fi

# Set up venv
mkdir -p "${PREFIX}"
"${MISE}" exec -- python -m venv "${VENV_PATH}"

# Install pynvim
"${VENV_PATH}/bin/python" -m pip install pynvim
