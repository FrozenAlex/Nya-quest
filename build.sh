#!/bin/sh
set -eu
cd "$(dirname "$0")"
qpm2 restore
qpm2 qmod zip
