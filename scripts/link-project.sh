#!/usr/bin/env bash
# Link a single local clone of figcraft-studio into a target project via symlink.
#
# Usage:
#   ./scripts/link-project.sh [--force] <target-project-dir>

set -euo pipefail

FORCE=0
TARGET_PROJECT=""

usage() {
  echo "Usage: $0 [--force] <target-project-dir>" >&2
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    -f|--force)
      FORCE=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    -*)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
    *)
      if [ -n "$TARGET_PROJECT" ]; then
        echo "Unexpected extra argument: $1" >&2
        usage
        exit 1
      fi
      TARGET_PROJECT="$1"
      shift
      ;;
  esac
done

if [ -z "$TARGET_PROJECT" ]; then
  usage
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
PLUGIN_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd -P)"

if [ ! -f "${PLUGIN_ROOT}/plugin.json" ]; then
  echo "Error: plugin.json not found in '${PLUGIN_ROOT}'." >&2
  exit 1
fi

if [ ! -d "$TARGET_PROJECT" ]; then
  echo "Error: target project directory does not exist: '${TARGET_PROJECT}'" >&2
  exit 1
fi

RESOLVED_TARGET="$(cd "$TARGET_PROJECT" && pwd -P)"
PLUGINS_DIR="${RESOLVED_TARGET}/.agents/plugins"
DEST="${PLUGINS_DIR}/figcraft-studio"

if [ "$DEST" = "$PLUGIN_ROOT" ]; then
  echo "Error: destination '${DEST}' is already the source plugin directory." >&2
  exit 1
fi

mkdir -p "$PLUGINS_DIR"

if [ -L "$DEST" ]; then
  if [ "$FORCE" -eq 1 ]; then
    rm -f "$DEST"
  else
    echo "Error: symlink already exists at '${DEST}'. Re-run with --force to replace it." >&2
    exit 1
  fi
elif [ -e "$DEST" ]; then
  echo "Error: a real directory or file already exists at '${DEST}'. Remove or back it up manually before linking." >&2
  exit 1
fi

ln -s "$PLUGIN_ROOT" "$DEST"

echo "Linked figcraft-studio symlink:"
echo "  Link:   ${DEST}"
echo "  Target: ${PLUGIN_ROOT}"
echo ""
echo "Next: open '${RESOLVED_TARGET}' in Antigravity and run /figcraft-setup once (if not already configured globally)."
