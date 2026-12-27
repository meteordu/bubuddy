#!/usr/bin/env bash
set -euo pipefail

# bubuddy macOS installer (Apple Silicon / macOS 13.0+)
#
# Built-in multi-mirror acceleration (auto-fallback) with strict SHA256 verification.
#
# Usage:
#   bash install.sh                       # install latest release to /Applications/bubuddy.app
#   bash install.sh --check               # only check macOS compatibility without downloading
#   bash install.sh --download-only <dir> # download & verify DMG only (do not install)
#
# Optional environment variables:
#   BUBUDDY_MIRROR_BASE=<url>  # custom mirror hosting bubuddy_<ver>_aarch64.dmg + SHA256SUMS
#   BUBUDDY_VERSION=<semver>   # pin a specific release version (e.g. 0.2.126)
#   BUBUDDY_DIRECT=1           # skip built-in acceleration proxies and download straight from GitHub

REPO="meteordu/bubuddy"
APP_NAME="bubuddy.app"
DEST_DIR="/Applications"
MIN_MACOS_MAJOR=13

MIRROR_BASE="${BUBUDDY_MIRROR_BASE:-}"
VERSION="${BUBUDDY_VERSION:-}"
DIRECT_ONLY="${BUBUDDY_DIRECT:-0}"
CHECK_ONLY=0
DOWNLOAD_ONLY_DIR=""

# Verified fast GitHub release acceleration proxies (ordered by direct China throughput).
# Every downloaded DMG is strictly verified against SHA256SUMS fetched independently
# from official GitHub or jsDelivr CDN; corrupted or mismatched responses are rejected.
PROXY_PREFIXES=(
  "https://edgeone.gh-proxy.org/"
  "https://hk.gh-proxy.org/"
  "https://cdn.gh-proxy.org/"
  "https://hk.gh-proxy.com/"
  "https://edgeone.gh-proxy.com/"
)

while [[ $# -gt 0 ]]; do
  case "$1" in
    --check)
      CHECK_ONLY=1
      shift
      ;;
    --download-only)
      [[ $# -ge 2 ]] || { echo "[bubuddy] --download-only requires a directory path" >&2; exit 2; }
      DOWNLOAD_ONLY_DIR="$2"
      shift 2
      ;;
    -h|--help)
      echo "Usage: bash install.sh [--check] [--download-only <dir>]"
      echo "Env: BUBUDDY_MIRROR_BASE=<url>  BUBUDDY_VERSION=<semver>  BUBUDDY_DIRECT=1"
      exit 0
      ;;
    *)
      echo "[bubuddy] Unknown option: $1" >&2
      exit 2
      ;;
  esac
done

log() { printf '[bubuddy] %s\n' "$*"; }
fail() { printf '[bubuddy] ERROR: %s\n' "$*" >&2; exit 1; }

# 1. Preflight: macOS + Apple Silicon + macOS 13.0+
[[ "$(uname -s)" == "Darwin" ]] || fail "bubuddy currently only provides a macOS installer."
[[ "$(uname -m)" == "arm64" ]] || fail "bubuddy requires an Apple Silicon Mac (arm64). Current arch: $(uname -m)."

MACOS_VER="$(sw_vers -productVersion)"
MACOS_MAJOR="${MACOS_VER%%.*}"
if [[ -z "$MACOS_MAJOR" || "$MACOS_MAJOR" -lt "$MIN_MACOS_MAJOR" ]]; then
  fail "bubuddy requires macOS ${MIN_MACOS_MAJOR}.0 or later (current: ${MACOS_VER})."
fi

log "Environment compatible: macOS ${MACOS_VER} (Apple Silicon arm64)."
if [[ "$CHECK_ONLY" -eq 1 ]]; then
  exit 0
fi

# 2. Setup temporary workspace
TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/bubuddy-install.XXXXXX")"
MOUNT_POINT=""
cleanup() {
  if [[ -n "$MOUNT_POINT" && -d "$MOUNT_POINT" ]]; then
    hdiutil detach "$MOUNT_POINT" -quiet >/dev/null 2>&1 || true
  fi
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

fetch_text() {
  local url="$1"
  local out="$2"
  curl -fsSL --connect-timeout 6 --max-time 12 "$url" -o "$out" 2>/dev/null
}

fetch_binary() {
  local url="$1"
  local out="$2"
  # Abort stalled mirrors (< 64 KB/s for 10s) so fallback kicks in quickly.
  curl -fL --retry 1 --connect-timeout 8 --speed-limit 65536 --speed-time 10 --progress-bar -o "$out" "$url"
}

# 3. Resolve latest version (custom mirror -> jsDelivr CDN -> GitHub API -> EdgeOne proxy)
if [[ -z "$VERSION" ]]; then
  log "Checking latest release version..."
  META_JSON="${TMP_DIR}/release.json"
  if [[ -n "$MIRROR_BASE" ]] && fetch_text "${MIRROR_BASE%/}/RELEASE.json" "$META_JSON"; then
    VERSION="$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([0-9][0-9.]*\)".*/\1/p' "$META_JSON" | head -n 1)"
  fi
  if [[ -z "$VERSION" ]] && fetch_text "https://cdn.jsdelivr.net/gh/${REPO}@main/RELEASE.json" "$META_JSON"; then
    VERSION="$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([0-9][0-9.]*\)".*/\1/p' "$META_JSON" | head -n 1)"
  fi
  if [[ -z "$VERSION" ]] && curl -fsSL --connect-timeout 6 --max-time 12 \
      -H "Accept: application/vnd.github+json" \
      "https://api.github.com/repos/${REPO}/releases/latest" -o "$META_JSON" 2>/dev/null; then
    VERSION="$(sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"v\{0,1\}\([0-9][0-9.]*\)".*/\1/p' "$META_JSON" | head -n 1)"
  fi
  if [[ -z "$VERSION" ]] && fetch_text "${PROXY_PREFIXES[0]}https://raw.githubusercontent.com/${REPO}/main/RELEASE.json" "$META_JSON"; then
    VERSION="$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([0-9][0-9.]*\)".*/\1/p' "$META_JSON" | head -n 1)"
  fi
fi

[[ -n "$VERSION" ]] || fail "Could not determine release version. Try setting BUBUDDY_VERSION=0.2.126."

DMG_NAME="bubuddy_${VERSION}_aarch64.dmg"
DMG_PATH="${TMP_DIR}/${DMG_NAME}"
SUMS_PATH="${TMP_DIR}/SHA256SUMS"
GH_BASE="https://github.com/${REPO}/releases/download/v${VERSION}"
GH_DMG_URL="${GH_BASE}/${DMG_NAME}"

# 4. Fetch SHA256SUMS from an independent trusted source (GitHub direct -> jsDelivr CDN -> custom mirror)
EXPECTED_SHA=""
extract_sha() {
  awk -v name="$DMG_NAME" '$2 == name && $1 ~ /^[0-9a-f]{64}$/ { print $1; exit }' "$1"
}

if fetch_text "${GH_BASE}/SHA256SUMS" "$SUMS_PATH"; then
  EXPECTED_SHA="$(extract_sha "$SUMS_PATH")"
fi
if [[ -z "$EXPECTED_SHA" ]] && fetch_text "https://cdn.jsdelivr.net/gh/${REPO}@main/SHA256SUMS" "$SUMS_PATH"; then
  EXPECTED_SHA="$(extract_sha "$SUMS_PATH")"
fi
if [[ -z "$EXPECTED_SHA" && -n "$MIRROR_BASE" ]] && fetch_text "${MIRROR_BASE%/}/SHA256SUMS" "$SUMS_PATH"; then
  EXPECTED_SHA="$(extract_sha "$SUMS_PATH")"
fi

if [[ -z "$EXPECTED_SHA" && "$DIRECT_ONLY" != "1" ]]; then
  # Refuse to use untrusted third-party proxies without an independent checksum.
  log "Warning: could not fetch independent SHA256SUMS; switching to direct GitHub download only."
  DIRECT_ONLY="1"
fi

# 5. Build ranked download URL list and download with strict SHA256 verification
CANDIDATE_LABELS=()
CANDIDATE_URLS=()

if [[ -n "$MIRROR_BASE" ]]; then
  CANDIDATE_LABELS+=("custom mirror")
  CANDIDATE_URLS+=("${MIRROR_BASE%/}/${DMG_NAME}")
fi

if [[ "$DIRECT_ONLY" != "1" ]]; then
  for prefix in "${PROXY_PREFIXES[@]}"; do
    host="${prefix#https://}"
    host="${host%/}"
    CANDIDATE_LABELS+=("mirror ${host}")
    CANDIDATE_URLS+=("${prefix}${GH_DMG_URL}")
  done
fi

CANDIDATE_LABELS+=("GitHub Releases (direct)")
CANDIDATE_URLS+=("${GH_DMG_URL}")

VERIFIED=0
for i in "${!CANDIDATE_URLS[@]}"; do
  label="${CANDIDATE_LABELS[$i]}"
  url="${CANDIDATE_URLS[$i]}"
  rm -f "$DMG_PATH"
  log "Downloading ${DMG_NAME} via ${label}..."
  if ! fetch_binary "$url" "$DMG_PATH"; then
    log "Failed or stalled via ${label}; trying next source..."
    continue
  fi
  ACTUAL_SHA="$(shasum -a 256 "$DMG_PATH" | awk '{ print $1 }')"
  if [[ -n "$EXPECTED_SHA" ]]; then
    if [[ "$ACTUAL_SHA" != "$EXPECTED_SHA" ]]; then
      log "SHA256 mismatch from ${label} (got ${ACTUAL_SHA}); rejecting and trying next source..."
      continue
    fi
    log "SHA256 verified (${label}): ${ACTUAL_SHA}"
  else
    log "Downloaded from direct GitHub (SHA256: ${ACTUAL_SHA})."
  fi
  VERIFIED=1
  break
done

[[ "$VERIFIED" -eq 1 ]] || fail "All download sources failed for ${DMG_NAME}."

if [[ -n "$DOWNLOAD_ONLY_DIR" ]]; then
  mkdir -p "$DOWNLOAD_ONLY_DIR"
  cp "$DMG_PATH" "${DOWNLOAD_ONLY_DIR%/}/${DMG_NAME}"
  log "Saved verified DMG to ${DOWNLOAD_ONLY_DIR%/}/${DMG_NAME}"
  exit 0
fi

# 6. Refuse to overwrite while bubuddy is running
if pgrep -x "bubu-tauri" >/dev/null 2>&1; then
  fail "bubuddy is currently running. Please quit bubuddy first, then re-run this installer."
fi

# 7. Mount DMG and install into /Applications
MOUNT_POINT="${TMP_DIR}/mnt"
mkdir -p "$MOUNT_POINT"
log "Verifying and mounting DMG..."
hdiutil attach -readonly -nobrowse -quiet -mountpoint "$MOUNT_POINT" "$DMG_PATH" \
  || fail "Failed to mount ${DMG_NAME}."

[[ -d "${MOUNT_POINT}/${APP_NAME}" ]] || fail "${APP_NAME} not found inside DMG."

STAGE_APP="${DEST_DIR}/.${APP_NAME}.new.$$"
TARGET_APP="${DEST_DIR}/${APP_NAME}"
log "Installing ${APP_NAME} to ${TARGET_APP}..."
ditto "${MOUNT_POINT}/${APP_NAME}" "$STAGE_APP"
if [[ -d "$TARGET_APP" ]]; then
  rm -rf "$TARGET_APP"
fi
mv "$STAGE_APP" "$TARGET_APP"

log "Installed bubuddy v${VERSION} to ${TARGET_APP}."
cat <<'EOF'

Next step (first launch):
- bubuddy is locally self-signed and not yet Apple-notarized.
- Open /Applications/bubuddy.app. If macOS blocks the first launch, go to:
  System Settings -> Privacy & Security -> click "Open Anyway" (仍要打开).
EOF
