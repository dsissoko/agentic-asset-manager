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
CONFIG_DIR="$REPO_ROOT/.a2m/config"
LOCAL_ENV="$CONFIG_DIR/.env"
if [[ -e "$LOCAL_ENV" ]]; then
  fail 'real local .env exists; refusing to modify it during tests'
fi
git check-ignore -q -- .a2m/config/.env || fail 'local .env is not ignored by Git'
git check-ignore -q -- .a2m/opencode/ || fail 'A2M OpenCode runtime is not ignored by Git'
git check-ignore -q -- .nodocs/opencode/ || fail 'legacy OpenCode runtime is not ignored by Git'
if git check-ignore -q -- .a2m/config/.env.example; then
  fail 'the example env file is incorrectly ignored by Git'
fi
mkdir -p "$CONFIG_DIR"
cleanup_local_env() {
  rm -f "$LOCAL_ENV"
}
trap 'cleanup_local_env; rm -rf "$TEST_ROOT"' EXIT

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

DEFAULT_REPO="$TEST_ROOT/default-repo"
mkdir -p "$DEFAULT_REPO/.nodocs/opencode"
cp "$SCRIPT" "$DEFAULT_REPO/ocd.sh"
printf 'legacy-session-fixture\n' >"$DEFAULT_REPO/.nodocs/opencode/keep.marker"
DEFAULT_LOG="$TEST_ROOT/default-opencode.log"
MOCK_LOG="$DEFAULT_LOG" output="$(PATH="$TOOLS" "$DEFAULT_REPO/ocd.sh" 2>&1)"
contains "$output" "$DEFAULT_REPO/.a2m/opencode"
[[ -d "$DEFAULT_REPO/.a2m/opencode/config" ]] || \
  fail 'default A2M runtime directory was not created'
[[ "$(cat "$DEFAULT_REPO/.nodocs/opencode/keep.marker")" == 'legacy-session-fixture' ]] || \
  fail 'legacy runtime data changed during default launch'
[[ "$output" == *"Project configuration and runtime data: $DEFAULT_REPO/.a2m/opencode"* ]] || \
  fail 'launcher did not report the new default runtime path'
printf 'PASS: A2M is the default runtime and legacy Nodocs data remains untouched\n'

help_output="$("$SCRIPT" --help 2>&1)"
contains "$help_output" '.a2m/opencode'
contains "$help_output" 'docs/operations/opencode-session-recovery.md'
contains "$help_output" 'not automatic'
printf 'PASS: launcher help explains the new path and manual recovery prompt\n'

LOCAL_LOG="$TEST_ROOT/file-opencode.log"
cat >"$LOCAL_ENV" <<'LOCAL_ENV_CONTENT'
# supported, local values
OCD_PORT=4110
OPENCODE_PASSWORD='local-file-password'
LOCAL_ENV_CONTENT
printf 'OCD_HOME=%s\n' "$TEST_ROOT/file-runtime" >>"$LOCAL_ENV"
LOCAL_HOME="$TEST_ROOT/file-runtime"
MOCK_LOG="$LOCAL_LOG" output="$(PATH="$TOOLS" env -u OCD_HOME -u OCD_PORT -u OPENCODE_PASSWORD \
  "$SCRIPT" --session env-file-test 2>&1)"
grep -Fq 'serve --hostname 127.0.0.1 --port 4110|local-file-password' "$LOCAL_LOG" || \
  fail 'local env values were not loaded by the launcher'
[[ -d "$LOCAL_HOME/config" ]] || fail 'relative OCD_HOME was not resolved against repository root'
[[ "$output" != *local-file-password* ]] || fail 'local password was printed to the terminal'
printf 'PASS: local env file loads supported settings without exposing secrets\n'

OVERRIDE_RUNTIME="$TEST_ROOT/override-runtime"
OVERRIDE_LOG="$TEST_ROOT/override-opencode.log"
rm -rf "$LOCAL_HOME"
MOCK_LOG="$OVERRIDE_LOG" output="$(PATH="$TOOLS" OCD_HOME="$OVERRIDE_RUNTIME" OCD_PORT=4111 \
  OPENCODE_PASSWORD=exported-password "$SCRIPT" --session env-override-test 2>&1)"
grep -Fq 'serve --hostname 127.0.0.1 --port 4111|exported-password' "$OVERRIDE_LOG" || \
  fail 'exported environment values did not override local env values'
[[ ! -e "$LOCAL_HOME" ]] || fail 'an absolute OCD_HOME override did not take precedence over local env'
printf 'PASS: exported launcher variables override local env values\n'

NONCE="$TEST_ROOT/should-not-run"
printf 'OCD_PORT=4112\nOPENCODE_PASSWORD=ignored\nBAD_KEY=$(touch %s)\n' "$NONCE" >"$LOCAL_ENV"
if output="$(PATH="$TOOLS" OCD_HOME="$TEST_ROOT/invalid-runtime" "$SCRIPT" 2>&1)"; then
  fail 'unsupported local env key unexpectedly succeeded'
fi
contains "$output" 'Unsupported setting BAD_KEY'
[[ ! -e "$NONCE" ]] || fail 'local env file executed shell command substitution'
[[ ! -e "$TEST_ROOT/invalid-runtime" ]] || fail 'invalid local env created runtime state'
[[ "$output" != *ignored* ]] || fail 'local env secret value was printed in error output'
printf 'PASS: unsupported env keys fail safely without executing shell syntax\n'

printf 'GITHUB_TOKEN=not-a-real-token\n' >"$LOCAL_ENV"
if output="$(PATH="$TOOLS" OCD_HOME="$TEST_ROOT/github-runtime" "$SCRIPT" 2>&1)"; then
  fail 'GITHUB_TOKEN was unexpectedly accepted from local env'
fi
contains "$output" 'Unsupported setting GITHUB_TOKEN'
[[ "$output" != *not-a-real-token* ]] || fail 'unsupported token value was printed'
printf 'PASS: GitHub credentials are rejected from local launcher env\n'

NONCE="$TEST_ROOT/supported-value-should-not-run"
printf 'OPENCODE_PASSWORD=$(touch %s)\n' "$NONCE" >"$LOCAL_ENV"
LITERAL_LOG="$TEST_ROOT/literal-value-opencode.log"
MOCK_LOG="$LITERAL_LOG" output="$(PATH="$TOOLS" env -u OPENCODE_PASSWORD \
  OCD_HOME="$TEST_ROOT/literal-runtime" \
  "$SCRIPT" 2>&1)"
LITERAL_PASSWORD="\$(touch $NONCE)"
grep -Fq -- "serve --hostname 127.0.0.1 --port 4097|$LITERAL_PASSWORD" "$LITERAL_LOG" || \
  { cat "$LITERAL_LOG" >&2; fail 'shell syntax in a supported value was not retained literally'; }
[[ ! -e "$NONCE" ]] || fail 'supported local env value executed shell syntax'
printf 'PASS: shell syntax in a supported value is treated as data, not executed\n'

rm -f "$LOCAL_ENV"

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
