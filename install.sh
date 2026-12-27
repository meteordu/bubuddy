#!/usr/bin/env bash
set -euo pipefail

# bubuddy macOS installer (Apple Silicon / macOS 13.0+)
# Usage:
#   bash install.sh              # install latest release to /Applications/bubuddy.app
#   bash install.sh --check      # only check macOS compatibility without downloading
#   BUBUDDY_MIRROR_BASE="https://cdn.example.com/bubuddy" bash install.sh

REPO="meteordu/bubuddy"
APP_NAME="bubuddy.app"
DEST_DIR="/Applications"
MIN_MACOS_MAJOR=13

# Optional fast mirror base URL (hosting the exact same DMG + SHA256SUMS).
# When set, the installer tries the mirror first and falls back to GitHub Releases.
MIRROR_BASE="${BUBUDDY_MIRROR_BASE:-}"
VERSION="${BUBUDDY_VERSION:-}"
CHECK_ONLY=0

for arg in "$@"; do
  case "$arg" in
    --check) CHECK_ONLY=1 ;;
    -h|--help)
      echo "Usage: bash install.sh [--check]"
      echo "Env: BUBUDDY_MIRROR_BASE=<url>  BUBUDDY_VERSION=<semver>"
      exit 0
      ;;
    *)
      echo "[bubuddy] Unknown option: $arg" >&2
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

# 2. Resolve version and release asset URLs
TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/bubuddy-install.XXXXXX")"
MOUNT_POINT=""
cleanup() {
  if [[ -n "$MOUNT_POINT" && -d "$MOUNT_POINT" ]]; then
    hdiutil detach "$MOUNT_POINT" -quiet >/dev/null 2>&1 || true
  fi
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

fetch() {
  local url="$1"
  local out="$2"
  curl -fL --retry 3 --retry-delay 2 --connect-timeout 15 --progress-bar -C - -o "$out" "$url"
}

if [[ -z "$VERSION" ]]; then
  log "Checking latest release version..."
  API_JSON="${TMP_DIR}/release.json"
  if [[ -n "$MIRROR_BASE" ]] && curl -fsSL --connect-timeout 10 "${MIRROR_BASE%/}/RELEASE.json" -o "$API_JSON" 2>/dev/null; then
    VERSION="$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([0-9][0-9.]*\)".*/\1/p' "$API_JSON" | head -n 1)"
  fi
  if [[ -z "$VERSION" ]]; then
    curl -fsSL --connect-timeout 15 -H "Accept: application/vnd.github+json" \
      "https://api.github.com/repos/${REPO}/releases/latest" -o "$API_JSON" \
      || fail "Failed to query latest release from GitHub. Try setting BUBUDDY_MIRROR_BASE or BUBUDDY_VERSION."
    VERSION="$(sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"v\{0,1\}\([0-9][0-9.]*\)".*/\1/p' "$API_JSON" | head -n 1)"
  fi
fi

[[ -n "$VERSION" ]] || fail "Could not determine release version."

DMG_NAME="bubuddy_${VERSION}_aarch64.dmg"
DMG_PATH="${TMP_DIR}/${DMG_NAME}"
SUMS_PATH="${TMP_DIR}/SHA256SUMS"
GH_BASE="https://github.com/${REPO}/releases/download/v${VERSION}"

# 3. Download DMG (mirror first if configured, then GitHub Releases)
DOWNLOADED=0
if [[ -n "$MIRROR_BASE" ]]; then
  MIRROR_DMG="${MIRROR_BASE%/}/${DMG_NAME}"
  log "Downloading ${DMG_NAME} from mirror (${MIRROR_DMG})..."
  if fetch "$MIRROR_DMG" "$DMG_PATH"; then
    DOWNLOADED=1
  else
    log "Mirror download failed; falling back to GitHub Releases..."
    rm -f "$DMG_PATH"
  fi
fi

if [[ "$DOWNLOADED" -eq 0 ]]; then
  log "Downloading ${DMG_NAME} from GitHub Releases..."
  fetch "${GH_BASE}/${DMG_NAME}" "$DMG_PATH" \
    || fail "Download failed. Check your network or provide a mirror via BUBUDDY_MIRROR_BASE."
fi

# 4. Verify SHA256 against official GitHub SHA256SUMS (or mirror fallback)
EXPECTED_SHA=""
if curl -fsSL --connect-timeout 15 "${GH_BASE}/SHA256SUMS" -o "$SUMS_PATH" 2>/dev/null \
   || { [[ -n "$MIRROR_BASE" ]] && curl -fsSL --connect-timeout 10 "${MIRROR_BASE%/}/SHA256SUMS" -o "$SUMS_PATH" 2>/dev/null; }; then
  EXPECTED_SHA="$(awk -v name="$DMG_NAME" '$2 == name { print $1; exit }' "$SUMS_PATH")"
fi

if [[ -n "$EXPECTED_SHA" ]]; then
  ACTUAL_SHA="$(shasum -a 256 "$DMG_PATH" | awk '{ print $1 }')"
  [[ "$ACTUAL_SHA" == "$EXPECTED_SHA" ]] \
    || fail "SHA256 mismatch! expected=${EXPECTED_SHA}, actual=${ACTUAL_SHA}"
  log "SHA256 verified: ${ACTUAL_SHA}"
else
  log "Warning: SHA256SUMS not found for v${VERSION}; skipping checksum verification."
fi

# 5. Refuse to overwrite while bubuddy is running
if pgrep -x "bubu-tauri" >/dev/null 2>&1; then
  fail "bubuddy is currently running. Please quit bubuddy first, then re-run this installer."
fi

# 6. Mount DMG and install into /Applications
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
