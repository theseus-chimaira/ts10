#!/bin/sh
# Build the host component and install into the selected PDP-10 prefix.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
: "${PDP10_PREFIX:?set PDP10_PREFIX}"
case "$PDP10_PREFIX" in /*) ;; *) PDP10_PREFIX="$PWD/$PDP10_PREFIX" ;; esac
export PDP10_PREFIX
: "${TMPDIR:=$HOME/tmp}"
export TMPDIR
mkdir -p "$TMPDIR"
. "$root/install-priv-v1.sh"
: "${JOBS:=2}"
case "$JOBS" in ''|*[!0-9]*|0) echo "invalid JOBS" >&2; exit 2;; esac

# Existing Makefiles own emulator and independent tape-reader builds.
cd "$root"
make -B -C src
make -B -j"$JOBS" -C src/tools dump10
p10_install_bin src/ts10 ts10
p10_install_bin src/tools/dump10 dump10
