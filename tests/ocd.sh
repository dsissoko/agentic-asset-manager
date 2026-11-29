#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)"
SCRIPT="$REPO_ROOT/ocd.sh"
TEST_ROOT="$(mktemp -d)"
trap 'rm -rf "$TEST_ROOT"' EXIT

TOOLS="$TEST_ROOT/tools"
mkdir -p "$TOOLS"
for tool in bash cat env grep mkdir rm rmdir sleep; do
  ln -s "$(command -v "$tool")" "$TOOLS/$tool"
done

cat >"$TOOLS/curl" <<'MOCK_CURL'
#!/usr/bin/env bash
for arg in "$@"; do
  if [[ "$arg" == '--connect-timeout' ]]; then
    # The selected localhost port is free.
    exit 7
  fi
done
# The mocked server is ready; no network request is made.
exit 0
MOCK_CURL
chmod +x "$TOOLS/curl"

cat >"$TOOLS/opencode" <<'MOCK_OPENCODE'
#!/usr/bin/env bash
if [[ "${1:-}" == '--version' ]]; then
  printf 'opencode v%s\n' "${MOCK_VERSION:-2.2.5}"
  exit 0
fi
printf '%s|%s\n' "$*" "${OPENCODE_PASSWORD-}" >>"$MOCK_LOG"
if [[ "${1:-}" == 'serve' ]]; then
  trap 'exit 0' TERM INT HUP
  while :; do
    read -r -t 1 _ || true
  done
fi
MOCK_OPENCODE
chmod +x "$TOOLS/opencode"

fail() {
  printf 'FAIL: %s\n' "$1" >&2
  exit 1
}

contains() {
  [[ "$1" == *"$2"* ]] || fail "expected output to contain: $2"
}

runtime="$TEST_ROOT/runtime"
NO_OPENCODE_TOOLS="$TEST_ROOT/no-opencode-tools"
mkdir -p "$NO_OPENCODE_TOOLS"
for tool in bash cat curl env grep mkdir rm rmdir sleep; do
  ln -s "$(command -v "$tool")" "$NO_OPENCODE_TOOLS/$tool"
done
if output="$(PATH="$NO_OPENCODE_TOOLS" OCD_HOME="$runtime" "$SCRIPT" 2>&1)"; then
  fail 'missing OpenCode unexpectedly succeeded'
fi
contains "$output" 'Required OpenCode version: v2.2.5'
contains "$output" 'https://github.com/anomalyco/opencode#installation'
[[ ! -e "$runtime" ]] || fail 'missing OpenCode created runtime state'
printf 'PASS: missing OpenCode reports pinned version and installation links\n'

if output="$(PATH="$TOOLS" OCD_HOME="$runtime" MOCK_VERSION=2.2.6 "$SCRIPT" 2>&1)"; then
  fail 'wrong OpenCode version unexpectedly succeeded'
fi
contains "$output" 'requires exactly v2.2.5'
[[ ! -e "$runtime" ]] || fail 'version mismatch created runtime state'
printf 'PASS: incompatible version stops before runtime setup\n'

if output="$(PATH="$TOOLS" OCD_HOME="$runtime" MOCK_VERSION=12.2.5 "$SCRIPT" 2>&1)"; then
  fail 'different major version unexpectedly matched the pin'
fi
contains "$output" 'requires exactly v2.2.5'
[[ ! -e "$runtime" ]] || fail 'non-matching version created runtime state'
printf 'PASS: version comparison rejects misleading numeric suffixes\n'

NO_CURL_TOOLS="$TEST_ROOT/no-curl-tools"
mkdir -p "$NO_CURL_TOOLS"
for tool in bash cat env grep mkdir rm rmdir sleep; do
  ln -s "$(command -v "$tool")" "$NO_CURL_TOOLS/$tool"
done
ln -s "$TOOLS/opencode" "$NO_CURL_TOOLS/opencode"
if output="$(PATH="$NO_CURL_TOOLS" OCD_HOME="$runtime" "$SCRIPT" 2>&1)"; then
  fail 'missing curl unexpectedly succeeded'
fi
contains "$output" 'Missing required command(s): curl'
[[ ! -e "$runtime" ]] || fail 'missing curl created runtime state'
printf 'PASS: missing required tool is identified before side effects\n'

MOCK_LOG="$TEST_ROOT/opencode.log"
export MOCK_LOG
output="$(PATH="$TOOLS" OCD_HOME="$runtime" "$SCRIPT" --session test-session 2>&1)"
contains "$output" 'Server ready; launching the TUI.'
[[ -d "$runtime/config" && -d "$runtime/data" && -d "$runtime/state" && -d "$runtime/cache" && -d "$runtime/logs" ]] || \
  fail 'project-scoped runtime directories were not created'
grep -Fq 'serve --hostname 127.0.0.1 --port 4097|secret' "$MOCK_LOG" || \
  fail 'server was not started on loopback with the selected port'
grep -Fq -- '--server http://127.0.0.1:4097 --session test-session|secret' "$MOCK_LOG" || \
  fail 'TUI was not connected to the owned server or arguments were not forwarded'
[[ ! -e "$runtime/launcher.lock" ]] || fail 'launcher lock was not cleaned up'
[[ "$output" != *secret* ]] || fail 'default password was printed to the terminal'
printf 'PASS: mocked server readiness, isolated runtime, TUI forwarding and cleanup\n'

CUSTOM_RUNTIME="$TEST_ROOT/custom-runtime"
CUSTOM_LOG="$TEST_ROOT/custom-opencode.log"
MOCK_LOG="$CUSTOM_LOG" output="$(PATH="$TOOLS" OCD_HOME="$CUSTOM_RUNTIME" OCD_PORT=4100 OPENCODE_PASSWORD=caller-provided "$SCRIPT" --session custom-session 2>&1)"
grep -Fq 'serve --hostname 127.0.0.1 --port 4100|caller-provided' "$CUSTOM_LOG" || \
  fail 'server did not inherit the caller-provided password'
grep -Fq -- '--server http://127.0.0.1:4100 --session custom-session|caller-provided' "$CUSTOM_LOG" || \
  fail 'TUI did not inherit the caller-provided password'
[[ "$output" != *caller-provided* ]] || fail 'caller-provided password was printed to the terminal'
[[ ! -e "$CUSTOM_RUNTIME/launcher.lock" ]] || fail 'custom-runtime launcher lock was not cleaned up'
printf 'PASS: caller-provided password is preserved for server and TUI without display\n'

printf '%s\n' 'All ocd.sh tests passed.'
