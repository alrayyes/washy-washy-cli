#!/bin/sh
# Grammar, spelling and the phonetic article, over the prose this repository
# owns, from the image .github/ltex/Dockerfile pins. A machine needs Docker and
# nothing else. Takes the files to check, or checks DOCS below.
set -eu
cd "$(dirname "$0")/.."

DOCS="README.md CONTRIBUTING.md CLAUDE.md SECURITY.md INSTALL.md"

if ! command -v docker >/dev/null 2>&1; then
  echo "lint-ltex needs docker, and it is not on PATH" >&2
  exit 1
fi
image=$(sed -n 's/^FROM //p' .github/ltex/Dockerfile)
if [ -z "$image" ]; then
  echo "no ltex-cli-plus image in .github/ltex/Dockerfile" >&2
  exit 1
fi

if [ $# -gt 0 ]; then files=$*; else
  files=""
  for f in $DOCS; do [ -f "$f" ] && files="$files $f"; done
fi

# ltex-cli-plus exits 3 when it finds something, not 1, so this tests for
# non-zero rather than a code.
# shellcheck disable=SC2086
docker run --rm --user "$(id -u):$(id -g)" -v "$PWD:/work:ro" -w /work \
  --entrypoint /usr/local/bin/ltex-cli-plus "$image" \
  --client-configuration=.ltex.json $files || {
  echo "ltex found grammar or spelling problems, or failed to run" >&2
  exit 1
}
