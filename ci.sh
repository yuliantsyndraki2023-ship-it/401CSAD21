#!/usr/bin/env sh
set -eu

npm ci
npm test
npm run build

expected="dist/hello-expected.txt"
actual="dist/hello-actual.txt"
trap 'rm -f "$expected" "$actual"' EXIT
printf 'Hello World\n' > "$expected"
node dist/hello.cjs > "$actual"
if ! cmp -s "$expected" "$actual"; then
  printf '%s\n' 'Artifact output did not match Hello World' >&2
  exit 1
fi
