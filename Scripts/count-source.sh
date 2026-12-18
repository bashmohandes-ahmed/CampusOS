#!/usr/bin/env bash
set -euo pipefail
printf 'Swift files: '
find CampusOS CampusOSTests -name '*.swift' | wc -l
printf 'Feature directories: '
find CampusOS/Sources/Features -type d | wc -l
