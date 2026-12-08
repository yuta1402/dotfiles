#!/bin/bash

set -eu

usage()
{
    cat <<EOF
Usage:
    $(basename "${0}") <command> <name>
EOF
}

if [ $# -ne 2 ]; then
    usage
    exit 1
fi

command="${1}"
name="${2}"

hyperfine "${command}" \
    --show-output \
    --warmup 3 \
    --runs 10 \
    --export-json bench.json \
    > /dev/null

jq --arg name "${name}" '[{
    name: $name,
    unit: "millisecond",
    value: ((.results[0].summary.time_wall_clock.mean // .results[0].mean) * 1000)
}]' bench.json
