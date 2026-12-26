#!/usr/bin/env bash
# Offline search and brief helper for FigCraft Studio design-data CSVs.
# Zero external dependencies (standard bash + awk + sort + head; no Python/Node/network).
#
# Examples:
#   ./scripts/get-style.sh domains
#   ./scripts/get-style.sh search --domain styles --query "editorial" --limit 5
#   ./scripts/get-style.sh search --domain typography --query "developer tool" --limit 5
#   ./scripts/get-style.sh brief --query "local bakery"

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
DATA_ROOT="${PLUGIN_ROOT}/assets/design-data"
MANIFEST_PATH="${DATA_ROOT}/manifest.json"

die() {
  echo "Error: $*" >&2
  exit 1
}

assert_safe_domain() {
  local d="$1"
  case "$d" in
    styles|colors|typography|products|ui-reasoning|charts|landing|ux-guidelines|app-interface|motion)
      [[ -f "${DATA_ROOT}/${d}.csv" ]] || die "CSV missing for domain '${d}'."
      ;;
    *)
      die "Unknown domain '${d}'. Available: styles, colors, typography, products, ui-reasoning, charts, landing, ux-guidelines, app-interface, motion"
      ;;
  esac
}

CMD="${1:-help}"
shift || true

case "$CMD" in
  help|-h|--help)
    cat <<'USAGE'
Usage:
  scripts/get-style.sh domains
  scripts/get-style.sh search --domain <name> [--query "<terms>"] [--limit <n>] [--include-deprecated] [--raw]
  scripts/get-style.sh brief --query "<industry or app concept>" [--include-deprecated] [--raw]
USAGE
    ;;

  domains)
    [[ -f "$MANIFEST_PATH" ]] || die "Manifest not found: $MANIFEST_PATH"
    cat "$MANIFEST_PATH"
    ;;

  search)
    DOMAIN="" QUERY="" LIMIT=5 INCLUDE_DEP=0 RAW=0
    while [[ $# -gt 0 ]]; do
      case "$1" in
        --domain) DOMAIN="${2:-}"; shift 2 ;;
        --query) QUERY="${2:-}"; shift 2 ;;
        --limit) LIMIT="${2:-5}"; shift 2 ;;
        --include-deprecated) INCLUDE_DEP=1; shift ;;
        --raw) RAW=1; shift ;;
        *) die "Unknown flag: $1" ;;
      esac
    done
    assert_safe_domain "$DOMAIN"
    [[ "$LIMIT" =~ ^[0-9]+$ ]] && (( LIMIT >= 1 && LIMIT <= 50 )) || die "Invalid --limit: $LIMIT (1..50)"

    awk -v domain="$DOMAIN" -v query="$QUERY" -v limit="$LIMIT" -v inc_dep="$INCLUDE_DEP" -v raw="$RAW" '
      function trim(s) {
        sub(/^[ \t\r\n]+/, "", s)
        sub(/[ \t\r\n]+$/, "", s)
        return s
      }
      function json_esc(s) {
        gsub(/\\/, "\\\\", s)
        gsub(/"/, "\\\"", s)
        gsub(/\r/, "", s)
        gsub(/\n/, "\\n", s)
        gsub(/\t/, "\\t", s)
        return s
      }
      function csv_parse(line, out,    len, i, c, inq, fld, n) {
        delete out
        len = length(line)
        inq = 0; fld = ""; n = 0
        for (i = 1; i <= len; i++) {
          c = substr(line, i, 1)
          if (inq) {
            if (c == "\"") {
              if (i < len && substr(line, i + 1, 1) == "\"") {
                fld = fld "\""
                i++
              } else {
                inq = 0
              }
            } else {
              fld = fld c
            }
          } else {
            if (c == "\"") inq = 1
            else if (c == ",") { n++; out[n] = fld; fld = "" }
            else fld = fld c
          }
        }
        n++; out[n] = fld
        return n
      }
      function has_inter(s,    lc) {
        lc = tolower(s)
        return (lc ~ /(^|[^a-z0-9])inter([ \t]+(tight|display))?([^a-z0-9]|$)/)
      }
      function dropped(dom, col) {
        if (raw == 1) return 0
        if (dom == "styles" && (col == "CSS/Technical Keywords" || col == "AI Prompt Keywords" || col == "Framework Compatibility" || col == "Implementation Checklist" || col == "Performance" || col == "Conversion-Focused" || col == "Parent Style ID" || col == "Replacement Domain" || col == "Replacement ID" || col == "Aliases")) return 1
        if (dom == "typography" && (col == "Google Fonts URL" || col == "CSS Import" || col == "Tailwind Config")) return 1
        if (dom == "motion" && (col == "GSAP Snippet" || col == "Framework Notes")) return 1
        if ((dom == "ux-guidelines" || dom == "app-interface") && (col == "Code Example Good" || col == "Code Example Bad")) return 1
        if (dom == "charts" && col == "Library Recommendation") return 1
        return 0
      }
      function is_low(tok) {
        return (tok ~ /^(app|apps|web|website|site|mobile|online|platform|tool|tools|local|digital|modern|new|my|the|and|for|with|from|your|system|software|general|design|style|ui|ux)$/)
      }
      BEGIN {
        qlc = tolower(query)
        gsub(/[^a-z0-9]+/, " ", qlc)
        nt = split(trim(qlc), rawt, / +/)
        ntok = 0
        for (i = 1; i <= nt; i++) {
          if (length(rawt[i]) >= 2 && !seen_tok[rawt[i]]++) {
            ntok++; toks[ntok] = rawt[i]
          }
        }
        total = 0
      }
      NR == 1 {
        sub(/^\xef\xbb\xbf/, "")
        sub(/\r$/, "")
        ncols = csv_parse($0, hdr)
        for (i = 1; i <= ncols; i++) colidx[hdr[i]] = i
        next
      }
      {
        sub(/\r$/, "")
        n = csv_parse($0, f)
        if (domain == "styles" && inc_dep == 0 && colidx["Status"] && f[colidx["Status"]] == "deprecated") next

        all = ""
        for (i = 1; i <= n; i++) all = all " " tolower(f[i])
        title = ""
        if (domain == "styles") title = tolower(f[colidx["Style Category"]] " " f[colidx["Style ID"]] " " f[colidx["Aliases"]])
        else if (domain == "colors" || domain == "products") title = tolower(f[colidx["Product Type"]])
        else if (domain == "typography") title = tolower(f[colidx["Font Pairing Name"]] " " f[colidx["Category"]])
        else if (domain == "ui-reasoning") title = tolower(f[colidx["UI_Category"]])
        else if (domain == "charts") title = tolower(f[colidx["Data Type"]] " " f[colidx["Best Chart Type"]])
        else if (domain == "landing") title = tolower(f[colidx["Pattern Name"]] " " f[colidx["Pattern ID"]] " " f[colidx["Aliases"]])
        else title = tolower(f[colidx["Category"]] " " f[colidx["Issue"]])

        sc = 0
        strong_hits = 0; strong_total = 0
        if (ntok == 0) {
          sc = 1
        } else {
          for (t = 1; t <= ntok; t++) {
            tok = toks[t]
            low = is_low(tok)
            w = low ? 0.35 : 1.0
            if (!low) strong_total++
            re = "(^|[^a-z0-9])" tok "([^a-z0-9]|$)"
            hit = 0
            if (title ~ re) { sc += 12 * w; hit = 1 }
            else if (index(title, tok) > 0) { sc += 6 * w; hit = 1 }
            if (all ~ re) { sc += 3 * w; hit = 1 }
            else if (index(all, tok) > 0) { sc += 1 * w; hit = 1 }
            if (hit && !low) strong_hits++
          }
          if (strong_total > 0 && strong_hits > 1) sc += (strong_hits - 1) * 4
        }

        if (ntok == 0 || sc > 0) {
          total++
          scores[total] = sc
          lines[total] = $0
          rownum[total] = NR
        }
      }
      END {
        # Sort indices descending by score (simple O(n*k) top-limit selection, n <= 194)
        k = (total < limit ? total : limit)
        printf "{\n  \"domain\": \"%s\",\n  \"query\": \"%s\",\n  \"totalHits\": %d,\n  \"returned\": %d,\n  \"results\": [", json_esc(domain), json_esc(query), total, k
        inter_hits = 0
        for (p = 1; p <= k; p++) {
          best_i = 0; best_s = -1
          for (i = 1; i <= total; i++) {
            if (!used[i] && scores[i] > best_s) { best_s = scores[i]; best_i = i }
          }
          used[best_i] = 1
          csv_parse(lines[best_i], f)
          printf "%s\n    {", (p > 1 ? "," : "")
          printf "\"_score\": %.2f", scores[best_i]
          for (c = 1; c <= ncols; c++) {
            cname = hdr[c]
            if (dropped(domain, cname)) continue
            outname = cname
            if (raw == 0 && domain == "styles") {
              if (index(cname, "Light Mode") == 1) outname = "lightMode"
              else if (index(cname, "Dark Mode") == 1) outname = "darkMode"
            }
            printf ", \"%s\": \"%s\"", json_esc(outname), json_esc(f[c])
          }
          if (domain == "typography" && (has_inter(f[colidx["Heading Font"]]) || has_inter(f[colidx["Body Font"]]))) {
            inter_hits++
            printf ", \"fontWarning\": \"Strict Font Rule: This pairing includes Inter (Inter Tight/Display included). Never default to Inter; substitute unless explicitly requested or missing-OS-font fallback.\""
          }
          printf "}"
        }
        printf "\n  ]"
        if (domain == "typography" && inter_hits > 0) {
          printf ",\n  \"strictFontRuleNotice\": \"%d returned pairing(s) contain Inter — see per-row fontWarning.\"", inter_hits
        }
        printf "\n}\n"
      }
    ' "${DATA_ROOT}/${DOMAIN}.csv"
    ;;

  brief)
    QUERY="" INCLUDE_DEP=0 RAW=0
    while [[ $# -gt 0 ]]; do
      case "$1" in
        --query) QUERY="${2:-}"; shift 2 ;;
        --include-deprecated) INCLUDE_DEP=1; shift ;;
        --raw) RAW=1; shift ;;
        *) die "Unknown flag: $1" ;;
      esac
    done
    [[ -n "$QUERY" ]] || die "Provide --query \"<industry or app concept>\" for brief mode."

    # Reuse search subcommand across products, ui-reasoning, styles, colors, and typography (demoting Inter in typography).
    PROD_JSON="$("$0" search --domain products --query "$QUERY" --limit 1)"
    REASON_JSON="$("$0" search --domain ui-reasoning --query "$QUERY" --limit 1)"
    DEP_FLAG=()
    (( INCLUDE_DEP == 1 )) && DEP_FLAG+=(--include-deprecated)
    RAW_FLAG=()
    (( RAW == 1 )) && RAW_FLAG+=(--raw)
    STYLES_JSON="$("$0" search --domain styles --query "$QUERY" --limit 3 "${DEP_FLAG[@]}" "${RAW_FLAG[@]}")"
    COLORS_JSON="$("$0" search --domain colors --query "$QUERY" --limit 3 "${RAW_FLAG[@]}")"
    TYPO_ALL="$("$0" search --domain typography --query "$QUERY" --limit 12 "${RAW_FLAG[@]}")"
    TYPO_JSON="$(printf '%s\n' "$TYPO_ALL" | awk '
      BEGIN { non = 0; inter = 0 }
      /^    \{/ {
        line = $0
        sub(/,[ \t]*$/, "", line)
        if (index(line, "\"fontWarning\"") > 0) { inter++; ilines[inter] = line }
        else { non++; nlines[non] = line }
      }
      END {
        k = 0
        for (i = 1; i <= non && k < 3; i++) { k++; pick[k] = nlines[i] }
        for (i = 1; i <= inter && k < 3; i++) { k++; pick[k] = ilines[i] }
        print "["
        for (i = 1; i <= k; i++) printf "    %s%s\n", pick[i], (i < k ? "," : "")
        print "  ]"
      }
    ')"

    printf '{\n  "query": "%s",\n  "products": %s,\n  "reasoning": %s,\n  "styles": %s,\n  "palettes": %s,\n  "typographyTop3InterDemoted": %s,\n  "strictFontPolicy": "Non-Inter typography pairings prioritized first; check fontWarning on any returned row."\n}\n' \
      "$(printf '%s' "$QUERY" | sed 's/\\/\\\\/g; s/"/\\"/g')" \
      "$PROD_JSON" \
      "$REASON_JSON" \
      "$STYLES_JSON" \
      "$COLORS_JSON" \
      "$TYPO_JSON"
    ;;

  *)
    die "Unknown command '$CMD'. Use: domains, search, brief, help"
    ;;
esac
