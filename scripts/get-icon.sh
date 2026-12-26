#!/usr/bin/env bash
# Offline search and extraction helper for FigCraft Studio bundled icon packs.
# Zero external dependencies (uses standard bash, tar, awk, sed).
#
# Examples:
#   ./scripts/get-icon.sh list
#   ./scripts/get-icon.sh search --query "sun" --limit 12
#   ./scripts/get-icon.sh get --pack phosphor --name sun --variant duotone --size 24 --color "#FFD60A"
#   ./scripts/get-icon.sh batch --spec "lucide:outline:search,tabler:filled:settings"

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
ICONS_ROOT="${PLUGIN_ROOT}/assets/icons"
MANIFEST_PATH="${ICONS_ROOT}/manifest.json"

die() {
  echo "Error: $*" >&2
  exit 1
}

assert_safe_token() {
  local val="$1" label="$2"
  [[ "$val" =~ ^[a-z0-9][a-z0-9_-]*$ ]] || die "Invalid ${label} '${val}'."
}

assert_safe_color() {
  local val="$1"
  [[ "$val" =~ ^(#[0-9A-Fa-f]{3,8}|[a-zA-Z]+|currentColor)$ ]] || die "Invalid color '${val}'."
}

default_variant_for() {
  case "$1" in
    phosphor) echo "regular" ;;
    tabler) echo "outline" ;;
    lucide) echo "outline" ;;
    hugeicons-free) echo "stroke-rounded" ;;
    *) die "Unknown pack '$1'. Available: phosphor, tabler, lucide, hugeicons-free" ;;
  esac
}

format_svg() {
  local raw="$1" size="$2" color="$3"
  [[ "$size" =~ ^[0-9]+$ ]] && (( size >= 1 && size <= 4096 )) || die "Size must be 1..4096 (got '${size}')."
  assert_safe_color "$color"
  local out="$raw"
  if [[ "$color" != "currentColor" ]]; then
    out="${out//currentColor/$color}"
  fi
  # Update standalone width/height attributes on opening <svg ...> tag only (never match stroke-width!).
  printf '%s' "$out" | awk -v sz="$size" '
    NR == 1 {
      if (match($0, /^<svg[^>]*>/)) {
        tag = substr($0, RSTART, RLENGTH)
        rest = substr($0, RSTART + RLENGTH)
        if (tag ~ /[ \t]width="[^"]*"/) sub(/[ \t]width="[^"]*"/, " width=\"" sz "\"", tag)
        else sub(/>$/, " width=\"" sz "\">", tag)
        if (tag ~ /[ \t]height="[^"]*"/) sub(/[ \t]height="[^"]*"/, " height=\"" sz "\"", tag)
        else sub(/>$/, " height=\"" sz "\">", tag)
        print tag rest
        next
      }
    }
    { print }
  '
}

json_escape() {
  local s="$1"
  s="${s//\\/\\\\}"
  s="${s//\"/\\\"}"
  s="${s//$'\n'/\\n}"
  s="${s//$'\r'/}"
  s="${s//$'\t'/\\t}"
  printf '%s' "$s"
}

CMD="${1:-help}"
shift || true

case "$CMD" in
  help|-h|--help)
    cat <<'USAGE'
Usage:
  scripts/get-icon.sh list
  scripts/get-icon.sh search --query <words> [--pack <id>] [--variant <v>] [--limit <n>]
  scripts/get-icon.sh get --pack <id> --name <name> [--variant <v>] [--size <px>] [--color <hex>] [--out <file>]
  scripts/get-icon.sh batch --spec "<pack>:<variant>:<name>[,...]" [--size <px>] [--color <hex>]
USAGE
    ;;

  list)
    [[ -f "$MANIFEST_PATH" ]] || die "Manifest not found: $MANIFEST_PATH"
    cat "$MANIFEST_PATH"
    ;;

  search)
    QUERY="" PACK="" VARIANT="" LIMIT=20
    while [[ $# -gt 0 ]]; do
      case "$1" in
        --query) QUERY="${2:-}"; shift 2 ;;
        --pack) PACK="${2:-}"; shift 2 ;;
        --variant) VARIANT="${2:-}"; shift 2 ;;
        --limit) LIMIT="${2:-20}"; shift 2 ;;
        *) die "Unknown flag: $1" ;;
      esac
    done
    [[ "$LIMIT" =~ ^[0-9]+$ ]] || die "Invalid --limit: $LIMIT"
    if [[ -n "$PACK" ]]; then assert_safe_token "$PACK" "pack"; fi
    if [[ -n "$VARIANT" ]]; then assert_safe_token "$VARIANT" "variant"; fi

    FILES=()
    if [[ -n "$PACK" ]]; then
      f="${ICONS_ROOT}/index/${PACK}.tsv"
      [[ -f "$f" ]] || die "Index not found for pack '${PACK}'."
      FILES+=("$f")
    else
      for f in "${ICONS_ROOT}/index/"*.tsv; do
        [[ -f "$f" ]] && FILES+=("$f")
      done
    fi

    QUERY_LC="$(printf '%s' "$QUERY" | tr '[:upper:]' '[:lower:]')"
    awk -F'\t' -v query="$QUERY_LC" -v want_var="$VARIANT" -v lim="$LIMIT" '
      BEGIN {
        ntok = split(query, toks, /[ ,]+/)
        total = 0
      }
      /^#/ || NF < 2 { next }
      {
        fname = FILENAME
        sub(/^.*\//, "", fname)
        sub(/\.tsv$/, "", fname)
        name = $1; vars = $2; tags = (NF >= 3 ? $3 : "")
        if (want_var != "" && index("," vars ",", "," want_var ",") == 0) next
        hay = name " " tags
        ok = 1
        for (i = 1; i <= ntok; i++) {
          if (toks[i] != "" && index(hay, toks[i]) == 0) { ok = 0; break }
        }
        if (!ok) next
        rank = 3
        if (ntok == 1 && toks[1] != "") {
          if (name == toks[1]) rank = 0
          else if (index(name, toks[1]) == 1) rank = 1
          else if (index(name, toks[1]) > 0) rank = 2
        } else if (query == "") rank = 0
        total++
        printf "%d\t%04d\t%s\t%s\t%s\t%s\n", rank, length(name), name, fname, vars, tags
      }
      END {
        printf "#TOTAL=%d\n", total > "/dev/stderr"
      }
    ' "${FILES[@]}" 2>/dev/null | sort -t$'\t' -k1,1n -k2,2n -k3,3 -k4,4 | head -n "$LIMIT" | awk -F'\t' '
      function esc(s) {
        gsub(/\\/, "\\\\", s)
        gsub(/"/, "\\\"", s)
        return s
      }
      BEGIN { print "[" }
      {
        if (NR > 1) print ","
        printf "  {\"pack\":\"%s\",\"name\":\"%s\",\"variants\":\"%s\",\"tags\":\"%s\"}", esc($4), esc($3), esc($5), esc($6)
      }
      END { print "\n]" }
    '
    ;;

  get)
    PACK="" NAME="" VARIANT="" SIZE=24 COLOR="#000000" OUT=""
    while [[ $# -gt 0 ]]; do
      case "$1" in
        --pack) PACK="${2:-}"; shift 2 ;;
        --name) NAME="${2:-}"; shift 2 ;;
        --variant) VARIANT="${2:-}"; shift 2 ;;
        --size) SIZE="${2:-24}"; shift 2 ;;
        --color) COLOR="${2:-#000000}"; shift 2 ;;
        --out) OUT="${2:-}"; shift 2 ;;
        *) die "Unknown flag: $1" ;;
      esac
    done
    assert_safe_token "$PACK" "pack"
    assert_safe_token "$NAME" "name"
    if [[ -z "$VARIANT" ]]; then VARIANT="$(default_variant_for "$PACK")"; fi
    assert_safe_token "$VARIANT" "variant"

    ARCHIVE="${ICONS_ROOT}/packs/${PACK}.tar.gz"
    [[ -f "$ARCHIVE" ]] || die "Archive not found: $ARCHIVE"
    ENTRY="${VARIANT}/${NAME}.svg"
    RAW="$(tar -xzOf "$ARCHIVE" "$ENTRY")" || die "Icon entry '${ENTRY}' not found in ${PACK}.tar.gz"
    SVG="$(format_svg "$RAW" "$SIZE" "$COLOR")"

    if [[ -n "$OUT" ]]; then
      mkdir -p "$(dirname "$OUT")"
      printf '%s' "$SVG" > "$OUT"
      printf '{"pack":"%s","variant":"%s","name":"%s","path":"%s"}\n' \
        "$(json_escape "$PACK")" "$(json_escape "$VARIANT")" "$(json_escape "$NAME")" "$(json_escape "$OUT")"
    else
      printf '%s\n' "$SVG"
    fi
    ;;

  batch)
    SPEC="" SIZE=24 COLOR="#000000"
    while [[ $# -gt 0 ]]; do
      case "$1" in
        --spec) SPEC="${2:-}"; shift 2 ;;
        --size) SIZE="${2:-24}"; shift 2 ;;
        --color) COLOR="${2:-#000000}"; shift 2 ;;
        *) die "Unknown flag: $1" ;;
      esac
    done
    [[ -n "$SPEC" ]] || die "Provide --spec \"pack:variant:name,pack:name,...\""
    assert_safe_color "$COLOR"

    TMP_DIR="$(mktemp -d)"
    trap 'rm -rf "$TMP_DIR"' EXIT

    IFS=',' read -r -a ITEMS <<< "$SPEC"
    PACKS=()
    NAMES=()
    VARIANTS=()
    for item in "${ITEMS[@]}"; do
      item="$(printf '%s' "$item" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
      [[ -z "$item" ]] && continue
      IFS=':' read -r p v n <<< "$item"
      if [[ -z "${n:-}" ]]; then
        n="$v"
        v="$(default_variant_for "$p")"
      fi
      assert_safe_token "$p" "pack"
      assert_safe_token "$v" "variant"
      assert_safe_token "$n" "name"
      PACKS+=("$p"); VARIANTS+=("$v"); NAMES+=("$n")
    done

    # Extract all entries per pack in a single tar pass
    UNIQUE_PACKS="$(printf '%s\n' "${PACKS[@]}" | sort -u)"
    while IFS= read -r upack; do
      [[ -z "$upack" ]] && continue
      ARCHIVE="${ICONS_ROOT}/packs/${upack}.tar.gz"
      [[ -f "$ARCHIVE" ]] || die "Archive not found: $ARCHIVE"
      mkdir -p "${TMP_DIR}/${upack}"
      ENTRIES=()
      for i in "${!PACKS[@]}"; do
        if [[ "${PACKS[$i]}" == "$upack" ]]; then
          ENTRIES+=("${VARIANTS[$i]}/${NAMES[$i]}.svg")
        fi
      done
      tar -xzf "$ARCHIVE" -C "${TMP_DIR}/${upack}" "${ENTRIES[@]}" 2>/dev/null || true
    done <<< "$UNIQUE_PACKS"

    printf '[\n'
    for i in "${!PACKS[@]}"; do
      p="${PACKS[$i]}"; v="${VARIANTS[$i]}"; n="${NAMES[$i]}"
      (( i > 0 )) && printf ',\n'
      fpath="${TMP_DIR}/${p}/${v}/${n}.svg"
      if [[ -f "$fpath" ]]; then
        svg="$(format_svg "$(cat "$fpath")" "$SIZE" "$COLOR")"
        printf '  {"pack":"%s","variant":"%s","name":"%s","svg":"%s"}' \
          "$(json_escape "$p")" "$(json_escape "$v")" "$(json_escape "$n")" "$(json_escape "$svg")"
      else
        printf '  {"pack":"%s","variant":"%s","name":"%s","error":"Icon not found: %s/%s.svg"}' \
          "$(json_escape "$p")" "$(json_escape "$v")" "$(json_escape "$n")" "$(json_escape "$v")" "$(json_escape "$n")"
      fi
    done
    printf '\n]\n'
    ;;

  *)
    die "Unknown command '$CMD'. Use: list, search, get, batch, help"
    ;;
esac
