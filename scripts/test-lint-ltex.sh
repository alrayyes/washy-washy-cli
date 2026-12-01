#!/bin/sh
# lint-ltex runs ltex from the pinned image. A fake docker records its arguments.
set -eu
for var in $(git rev-parse --local-env-vars); do unset "$var"; done
tmp=$(cd "$(mktemp -d)" && pwd -P)
trap 'rm -rf "$tmp"' EXIT
src=$(cd "$(dirname "$0")" && pwd)/lint-ltex.sh
failed=0
fail() { echo "FAIL: $1"; failed=1; }

mkdir -p "$tmp/bin" "$tmp/repo/scripts" "$tmp/repo/.github/ltex" "$tmp/nodocker"
cp "$src" "$tmp/repo/scripts/lint-ltex.sh"
printf '#!/bin/sh\nprintf "%%s\\n" "$*" >"%s/args"\n' "$tmp" >"$tmp/bin/docker"
chmod +x "$tmp/bin/docker"
image="ghcr.io/alrayyes/ltex-cli-plus:0.0.0@sha256:$(printf '%064d' 1)"
echo "FROM $image" >"$tmp/repo/.github/ltex/Dockerfile"
echo '{}' >"$tmp/repo/.ltex.json"
echo hi >"$tmp/repo/README.md"

PATH="$tmp/bin:$PATH" "$tmp/repo/scripts/lint-ltex.sh" >"$tmp/log" 2>&1 || fail "the run failed: $(cat "$tmp/log")"
grep -Fq -- "$image" "$tmp/args" || fail "the pinned image was not used: $(cat "$tmp/args")"
grep -Fq -- ":/work:ro" "$tmp/args" || fail "the tree is not mounted read-only: $(cat "$tmp/args")"
grep -Fq -- "--client-configuration=.ltex.json README.md" "$tmp/args" || fail "the docs were not passed: $(cat "$tmp/args")"
PATH="$tmp/bin:$PATH" "$tmp/repo/scripts/lint-ltex.sh" a.md >/dev/null 2>&1 || true
grep -Fq -- ".ltex.json a.md" "$tmp/args" || fail "named files were not passed: $(cat "$tmp/args")"

printf '#!/bin/sh\nexit 3\n' >"$tmp/bin/docker"
! PATH="$tmp/bin:$PATH" "$tmp/repo/scripts/lint-ltex.sh" >/dev/null 2>&1 || fail "a finding did not fail the script"

for t in sh dirname sed; do ln -s "$(command -v "$t")" "$tmp/nodocker/$t"; done
! PATH="$tmp/nodocker" "$tmp/repo/scripts/lint-ltex.sh" >"$tmp/log" 2>&1 || fail "passed without docker"
grep -Fq 'docker' "$tmp/log" || fail "missing docker is not named"
exit "$failed"
