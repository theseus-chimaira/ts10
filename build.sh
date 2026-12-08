#!/bin/sh
# Build the host component and install into the selected PDP-10 prefix.
set -efu
root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
PDP10_PREFIX=${PDP10_PREFIX-/usr/local}
: "${PDP10_PREFIX:?PDP10_PREFIX must not be empty}"
case "$PDP10_PREFIX" in /*) ;; *) PDP10_PREFIX="$PWD/$PDP10_PREFIX" ;; esac
export PDP10_PREFIX
: "${TMPDIR:=$HOME/tmp}"
export TMPDIR
mkdir -p "$TMPDIR"
: "${JOBS:=2}"
case "$JOBS" in ''|*[!0-9]*|0) echo "invalid JOBS" >&2; exit 2;; esac

# Existing Makefiles own emulator and independent tape-reader builds.
cd "$root"
make -B -C src
make -B -j"$JOBS" -C src/tools dump10
# Split SUDO into a command and optional arguments, with globbing disabled.
# An empty SUDO runs the installation directly.
${SUDO-sudo} sh -eu -c '
    bin_dir=$1
    shift
    mkdir -p "$bin_dir"
    for binary do
        name=${binary##*/}
        tmp=$(mktemp "$bin_dir/.$name.XXXXXXXX")
        trap '\''rm -f -- "$tmp"'\'' EXIT
        trap '\''exit 1'\'' HUP INT TERM
        install -m 755 "$binary" "$tmp"
        mv -fT -- "$tmp" "$bin_dir/$name"
        trap - EXIT HUP INT TERM
    done
' sh "${PDP10_PREFIX%/}/bin" src/ts10 src/tools/dump10
