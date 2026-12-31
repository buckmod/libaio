#!/usr/bin/env bash
set -euo pipefail
src=$(realpath "$1")
out=$(realpath "$2")
CC=$(realpath -s "$(command -v "$3")")
AR=$(realpath -s "$(command -v "$4")")
export CC AR
shift 4
export CFLAGS="$* -fPIC"
cd "$BUCK_SCRATCH_PATH"
mkdir -p "$out"/{include,lib}

cp -R "$src/src" .
cd src
make -j4 CC="$CC" AR="$AR" CFLAGS="$CFLAGS -I."
cp libaio.h "$out/include/"
cp libaio.a "$out/lib/"
cp libaio.so.1.0.2 "$out/lib/libaio.so.1"
