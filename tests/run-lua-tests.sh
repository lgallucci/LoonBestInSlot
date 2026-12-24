#!/bin/sh

cd "$(dirname "$0")/.." || exit 1

if ! command -v lua >/dev/null 2>&1; then
    echo "Lua is required to run the tests." >&2
    exit 1
fi

passed=0
failed=0
for test in tests/*.lua; do
    [ -f "$test" ] || continue
    printf '\n==> %s\n' "$test"
    if lua "$test"; then
        passed=$((passed + 1))
    else
        echo "FAILED: $test" >&2
        failed=$((failed + 1))
    fi
done

printf '\nLua tests: %s passed, %s failed\n' "$passed" "$failed"
if [ "$((passed + failed))" -eq 0 ]; then
    echo "No Lua tests found." >&2
    exit 1
fi
[ "$failed" -eq 0 ]
