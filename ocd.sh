#!/usr/bin/env bash
# Launch this repository with its isolated, pinned OpenCode environment.
set -euo pipefail

readonly REQUIRED_OPENCODE_VERSION='2.2.5'
readonly OPENCODE_REPOSITORY='https://github.com/anomalyco/opencode'
readonly OPENCODE_INSTALL_URL="$OPENCODE_REPOSITORY#installation"
readonly OPENCODE_RELEASE_URL="$OPENCODE_REPOSITORY/releases/tag/v$REQUIRED_OPENCODE_VERSION"

SCRIPT_PATH="${BASH_SOURCE[0]}"
SCRIPT_DIR="${SCRIPT_PATH%/*}"
[[ "$SCRIPT_DIR" != "$SCRIPT_PATH" ]] || SCRIPT_DIR='.'
SCRIPT_DIR="$(cd -- "$SCRIPT_DIR" && pwd -P)"

usage() {
  cat <<EOF
Usage: ./ocd.sh [OpenCode arguments...]

Launch this repository with OpenCode v$REQUIRED_OPENCODE_VERSION.
Optional OCD_HOME and OCD_PORT environment variables override the runtime
directory and first server port (defaults: .a2m/opencode and 4097).
Legacy .nodocs/opencode data is left untouched. For user-led recovery guidance,
see docs/operations/opencode-session-recovery.md; the prompt is not automatic.
EOF
}

if [[ "${1:-}" == '--help' || "${1:-}" == '-h' ]]; then
  usage
  exit 0
fi

ENV_FILE="$SCRIPT_DIR/.a2m/config/.env"
if [[ -f "$ENV_FILE" ]]; then
  env_file_keys=' '
  line_number=0
  while IFS= read -r line || [[ -n "$line" ]]; do
    ((line_number += 1))
    line="${line#"${line%%[![:space:]]*}"}"
    [[ -z "$line" || "$line" == \#* ]] && continue
    if [[ ! "$line" =~ ^([A-Z_][A-Z0-9_]*)[[:space:]]*=[[:space:]]*(.*)$ ]]; then
      printf '[ocd] Invalid setting in %s at line %s. Use KEY=VALUE assignments.\n' \
        "$ENV_FILE" "$line_number" >&2
      exit 2
    fi
    key="${BASH_REMATCH[1]}"
    value="${BASH_REMATCH[2]}"
    value="${value%"${value##*[![:space:]]}"}"
    case "$key" in
      OPENCODE_PASSWORD|OCD_HOME|OCD_PORT) ;;
      *)
        printf '[ocd] Unsupported setting %s in %s at line %s.\n' \
          "$key" "$ENV_FILE" "$line_number" >&2
        exit 2
        ;;
    esac
    case "$env_file_keys" in
      *" $key "*)
        printf '[ocd] Duplicate setting %s in %s at line %s.\n' \
          "$key" "$ENV_FILE" "$line_number" >&2
        exit 2
        ;;
    esac
    env_file_keys+="$key "
    if [[ ${!key+x} != x ]]; then
      if [[ "$value" == \'* || "$value" == \"* ]]; then
        quote="${value:0:1}"
        if [[ ${#value} -lt 2 || "${value: -1}" != "$quote" ]]; then
          printf '[ocd] Invalid quoting for %s in %s at line %s.\n' \
            "$key" "$ENV_FILE" "$line_number" >&2
          exit 2
        fi
        value="${value:1:${#value}-2}"
        if [[ "$value" == *"$quote"* ]]; then
          printf '[ocd] Invalid quoting for %s in %s at line %s.\n' \
            "$key" "$ENV_FILE" "$line_number" >&2
          exit 2
        fi
      elif [[ "$value" == *\'* || "$value" == *\"* ]]; then
        printf '[ocd] Invalid quoting for %s in %s at line %s.\n' \
          "$key" "$ENV_FILE" "$line_number" >&2
        exit 2
      fi
      printf -v "$key" '%s' "$value"
    fi
  done <"$ENV_FILE"
fi

missing_tools=()
for tool in cat curl mkdir rm rmdir sleep; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    missing_tools+=("$tool")
  fi
done
if ! command -v opencode >/dev/null 2>&1; then
  missing_tools+=(opencode)
fi

if ((${#missing_tools[@]})); then
  printf '[ocd] Missing required command(s): %s\n' "${missing_tools[*]}" >&2
  if [[ " ${missing_tools[*]} " == *' opencode '* ]]; then
    printf '[ocd] Required OpenCode version: v%s\n' "$REQUIRED_OPENCODE_VERSION" >&2
    printf '[ocd] Install that exact version; do not use an unpinned latest install.\n' >&2
    printf '[ocd] Official installation instructions: %s\n' "$OPENCODE_INSTALL_URL" >&2
    printf '[ocd] Versioned release: %s\n' "$OPENCODE_RELEASE_URL" >&2
  fi
  exit 127
fi

if ! version_output="$(opencode --version 2>&1)"; then
  printf '[ocd] Could not determine the OpenCode version.\n' >&2
  printf '[ocd] Required version: v%s\n' "$REQUIRED_OPENCODE_VERSION" >&2
  printf '[ocd] Official installation instructions: %s\n' "$OPENCODE_INSTALL_URL" >&2
  printf '[ocd] Versioned release: %s\n' "$OPENCODE_RELEASE_URL" >&2
  exit 1
fi

if [[ ! "$version_output" =~ ^opencode[[:space:]]+v?2[.]2[.]5([[:space:]]|$) ]]; then
  printf '[ocd] Incompatible OpenCode version: %s\n' "$version_output" >&2
  printf '[ocd] This project requires exactly v%s.\n' "$REQUIRED_OPENCODE_VERSION" >&2
  printf '[ocd] Install that exact version; do not use an unpinned latest install.\n' >&2
  printf '[ocd] Official installation instructions: %s\n' "$OPENCODE_INSTALL_URL" >&2
  printf '[ocd] Versioned release: %s\n' "$OPENCODE_RELEASE_URL" >&2
  exit 1
fi

OCD_HOME="${OCD_HOME:-$SCRIPT_DIR/.a2m/opencode}"
case "$OCD_HOME" in
  /*) RUNTIME_DIR="$OCD_HOME" ;;
  *) RUNTIME_DIR="$SCRIPT_DIR/$OCD_HOME" ;;
esac
CONFIG_DIR="$RUNTIME_DIR/config"
DATA_DIR="$RUNTIME_DIR/data"
STATE_DIR="$RUNTIME_DIR/state"
CACHE_DIR="$RUNTIME_DIR/cache"
LOG_DIR="$RUNTIME_DIR/logs"
LOCK_DIR="$RUNTIME_DIR/launcher.lock"

OCD_PORT="${OCD_PORT:-4097}"
if [[ ! "$OCD_PORT" =~ ^[0-9]+$ ]] || ((OCD_PORT < 1 || OCD_PORT > 65535)); then
  printf '[ocd] Invalid OCD_PORT: %s (expected 1..65535).\n' "$OCD_PORT" >&2
  exit 2
fi

mkdir -p "$CONFIG_DIR" "$DATA_DIR" "$STATE_DIR" "$CACHE_DIR" "$LOG_DIR"

if ! mkdir "$LOCK_DIR" 2>/dev/null; then
  lock_pid=''
  if [[ -r "$LOCK_DIR/pid" ]]; then
    IFS= read -r lock_pid <"$LOCK_DIR/pid" || true
  fi
  if [[ "$lock_pid" =~ ^[0-9]+$ ]] && kill -0 "$lock_pid" 2>/dev/null; then
    printf '[ocd] Another project launcher is active (pid %s).\n' "$lock_pid" >&2
    printf '[ocd] Runtime state: %s\n' "$RUNTIME_DIR" >&2
    exit 1
  fi
  if [[ -e "$LOCK_DIR/pid" ]]; then
    rm -f "$LOCK_DIR/pid"
  fi
  if ! rmdir "$LOCK_DIR" 2>/dev/null || ! mkdir "$LOCK_DIR" 2>/dev/null; then
    printf '[ocd] Cannot acquire launcher lock: %s\n' "$LOCK_DIR" >&2
    printf '[ocd] Inspect and remove a stale lock directory manually if safe.\n' >&2
    exit 1
  fi
fi

SERVER_PID=''
cleanup() {
  local exit_status=$?
  trap - EXIT INT TERM HUP
  if [[ -n "$SERVER_PID" ]] && kill -0 "$SERVER_PID" 2>/dev/null; then
    kill "$SERVER_PID" 2>/dev/null || true
    wait "$SERVER_PID" 2>/dev/null || true
  fi
  rm -f "$LOCK_DIR/pid"
  rmdir "$LOCK_DIR" 2>/dev/null || true
  exit "$exit_status"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
trap 'exit 129' HUP

printf '%s\n' "$BASHPID" >"$LOCK_DIR/pid"

# Keep project runtime/configuration separate from other OpenCode workspaces.
export OPENCODE_CONFIG_DIR="$CONFIG_DIR"
export XDG_DATA_HOME="$DATA_DIR"
export XDG_STATE_HOME="$STATE_DIR"
export XDG_CACHE_HOME="$CACHE_DIR"
unset OPENCODE_DB OPENCODE_DATA_DIR OPENCODE_SESSION_ID \
  OPENCODE_TERMINAL OPENCODE_CONFIG OPENCODE_CONFIG_CONTENT \
  OPENCODE_SERVER_PASSWORD OPENCODE_SERVER_USERNAME GITHUB_TOKEN GH_TOKEN
export OPENCODE_PASSWORD="${OPENCODE_PASSWORD:-secret}"

port="$OCD_PORT"
port_found=0
for ((attempt = 0; attempt < 100 && port <= 65535; attempt++, port++)); do
  if ! curl --noproxy '*' --silent --connect-timeout 1 --max-time 1 \
    --output /dev/null "http://127.0.0.1:$port/" 2>/dev/null; then
    port_found=1
    break
  fi
done
if ((port_found == 0)); then
  printf '[ocd] No free localhost port found from %s through %s.\n' \
    "$OCD_PORT" "$port" >&2
  exit 1
fi

SERVER_URL="http://127.0.0.1:$port"
LOG_FILE="$LOG_DIR/server-$port.log"
printf '[ocd] Starting OpenCode v%s on %s\n' "$REQUIRED_OPENCODE_VERSION" "$SERVER_URL"
opencode serve --hostname 127.0.0.1 --port "$port" >"$LOG_FILE" 2>&1 &
SERVER_PID=$!

ready=0
start_seconds=$SECONDS
while ((SECONDS - start_seconds < 120)); do
  if curl --noproxy '*' --fail --silent --max-time 2 \
    --output /dev/null "$SERVER_URL/global/health" 2>/dev/null; then
    ready=1
    break
  fi
  if ! kill -0 "$SERVER_PID" 2>/dev/null; then
    break
  fi
  sleep 1
done

if ((ready == 0)); then
  printf '[ocd] OpenCode server did not become ready.\n' >&2
  printf '[ocd] Check server log: %s\n' "$LOG_FILE" >&2
  exit 1
fi

printf '[ocd] Server ready; launching the TUI.\n'
printf '[ocd] Project configuration and runtime data: %s\n' "$RUNTIME_DIR"
opencode --server "$SERVER_URL" "$@"
