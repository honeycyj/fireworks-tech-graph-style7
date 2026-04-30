#!/bin/bash
# Local convenience wrapper: validate an existing SVG and export <name>-2x.png
# using the customized style 7 workflow.

set -euo pipefail

RED='\033[0;31m'
NC='\033[0m'

usage() {
    cat << USAGE
Usage: $0 <diagram.svg> [diagram-type]

Defaults:
  diagram-type: flowchart
  style:        7
  PNG output:   <diagram>-2x.png at 3840px width

Example:
  $0 ./output/gimbal-control.svg
  $0 ./output/architecture.svg architecture
USAGE
    exit 0
}

if [ "${1:-}" = "-h" ] || [ "${1:-}" = "--help" ]; then
    usage
fi

SVG_FILE="${1:-}"
TYPE="${2:-flowchart}"

if [ -z "$SVG_FILE" ]; then
    echo -e "${RED}Error: SVG file is required${NC}"
    usage
fi

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PNG_FILE="${SVG_FILE%.svg}-2x.png"
WIDTH="3840"

case "$TYPE" in
    architecture|data-flow|flowchart|sequence|comparison|timeline|mind-map|agent|memory|use-case|class|state-machine|er-diagram|network-topology)
        ;;
    *)
        echo -e "${RED}Error: invalid diagram type: $TYPE${NC}"
        exit 1
        ;;
esac

if [ ! -f "$SVG_FILE" ]; then
    echo -e "${RED}Error: file not found: $SVG_FILE${NC}"
    exit 1
fi

echo "Validating style 7 SVG: $SVG_FILE"
bash "${SKILL_DIR}/scripts/validate-svg.sh" "$SVG_FILE"

echo
echo "Exporting 2x PNG: $PNG_FILE"
if command -v rsvg-convert &> /dev/null; then
    rsvg-convert -w "$WIDTH" "$SVG_FILE" -o "$PNG_FILE"
elif [ -f "${SKILL_DIR}/scripts/render-png.mjs" ] && [ -d "${SKILL_DIR}/node_modules/@resvg/resvg-js" ]; then
    node "${SKILL_DIR}/scripts/render-png.mjs" "$SVG_FILE" "$PNG_FILE" "$WIDTH"
else
    echo -e "${RED}Error: no PNG renderer found${NC}"
    echo "Install rsvg-convert or run npm install @resvg/resvg-js inside the skill directory."
    exit 1
fi

PNG_SIZE=$(du -h "$PNG_FILE" | cut -f1)
echo "Done: $PNG_FILE (${PNG_SIZE})"
