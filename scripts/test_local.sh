#!/usr/bin/env bash
# Build and run every problem with plain nasm + gcc.
# Usage: bash scripts/test_local.sh
set -euo pipefail

cd "$(dirname "$0")/.."
build="${BUILD_DIR:-build-local}"
rm -rf "$build"
mkdir -p "$build"

count=0
failed=0
while IFS= read -r dir; do
    name="$(basename "$dir")"
    count=$((count + 1))
    if ! nasm -f elf64 -Ox -o "$build/$name.o" "$dir/solution.asm"; then
        echo "ASM FAIL: $name"
        failed=$((failed + 1))
        continue
    fi
    if ! gcc -std=c11 -O2 -Wall -Wextra \
        -Iinclude -Itests \
        "$dir/test.c" "$build/$name.o" -o "$build/$name"; then
        echo "CC FAIL: $name"
        failed=$((failed + 1))
        continue
    fi
    if ! "$build/$name"; then
        echo "TEST FAIL: $name"
        failed=$((failed + 1))
    fi
done < <(find problems -mindepth 1 -maxdepth 1 -type d | sort)

echo
echo "Problems: $count, failures: $failed"
test "$failed" -eq 0
