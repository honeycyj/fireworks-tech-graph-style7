#!/bin/bash
# SVG Diagram Generation - Validates and exports SVG diagrams with PNG export

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Default values for the local workflow: style 7, no title, 2x PNG.
STYLE="7"
WIDTH="3840"
OUTPUT_DIR="."
VALIDATE=true
TYPE="flowchart"

# Valid diagram types
VALID_TYPES="architecture|data-flow|flowchart|sequence|comparison|timeline|mind-map|agent|memory|use-case|class|state-machine|er-diagram|network-topology"

usage() {
    cat << USAGE
Usage: $0 [OPTIONS]

Options:
    -t, --type TYPE        Diagram type ($VALID_TYPES, default: flowchart)
    -s, --style STYLE      Style number (1-7, default: 7)
    -o, --output PATH      Output path (default: current directory)
    -w, --width WIDTH      PNG width in pixels (default: 3840)
    --no-validate          Skip validation
    -h, --help             Show this help

Examples:
    $0 -o ./output/diagram.svg
    $0 -t architecture -o ./output/arch.svg
    $0 -t sequence -w 3840 -o ./output/sequence.svg
USAGE
    exit 0
}

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        -t|--type)
            TYPE="$2"
            shift 2
            ;;
        -s|--style)
            STYLE="$2"
            shift 2
            ;;
        -o|--output)
            OUTPUT_PATH="$2"
            shift 2
            ;;
        -w|--width)
            WIDTH="$2"
            shift 2
            ;;
        --no-validate)
            VALIDATE=false
            shift
            ;;
        -h|--help)
            usage
            ;;
        *)
            echo -e "${RED}Unknown option: $1${NC}"
            usage
            ;;
    esac
done

# Validate type
VALID_TYPE=false
for t in architecture data-flow flowchart sequence comparison timeline mind-map agent memory use-case class state-machine er-diagram network-topology; do
    if [ "$TYPE" = "$t" ]; then
        VALID_TYPE=true
        break
    fi
done

if [ "$VALID_TYPE" = false ]; then
    echo -e "${RED}Error: Invalid diagram type '$TYPE'${NC}"
    echo "Valid types: $VALID_TYPES"
    exit 1
fi

# Determine output path
if [ -z "${OUTPUT_PATH:-}" ]; then
    BASENAME="${TYPE}-style${STYLE}"
    SVG_FILE="${OUTPUT_DIR}/${BASENAME}.svg"
    PNG_FILE="${OUTPUT_DIR}/${BASENAME}.png"
else
    SVG_FILE="$OUTPUT_PATH"
    PNG_FILE="${OUTPUT_PATH%.svg}.png"
fi

echo -e "${BLUE}Generating ${TYPE} diagram (style ${STYLE})...${NC}"
echo "Output: $SVG_FILE"

# Load style reference
SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STYLE_FILE=$(find "${SKILL_DIR}/references" -maxdepth 1 -type f -name "style-${STYLE}-*.md" | head -n 1)

if [ -z "${STYLE_FILE:-}" ] || [ ! -f "$STYLE_FILE" ]; then
    echo -e "${RED}Error: Style file not found: ${STYLE_FILE}${NC}"
    echo "Available styles: 1-7"
    exit 1
fi

# Note: Actual SVG generation is done by Claude Code
# This script provides validation and export only

echo -e "${YELLOW}Note: SVG content generation requires Claude Code${NC}"
echo -e "${YELLOW}This script provides validation and export only${NC}"

# Validate if SVG exists
if [ -f "$SVG_FILE" ]; then
    if [ "$VALIDATE" = true ]; then
        echo -e "\n${BLUE}Validating SVG...${NC}"
        if bash "${SKILL_DIR}/scripts/validate-svg.sh" "$SVG_FILE"; then
            echo -e "${GREEN}Validation passed${NC}"
        else
            echo -e "${RED}Validation failed${NC}"
            exit 1
        fi
    fi

    # Export PNG
    echo -e "\n${BLUE}Exporting PNG (width: ${WIDTH}px)...${NC}"
    if command -v rsvg-convert &> /dev/null; then
        if rsvg-convert -w "$WIDTH" "$SVG_FILE" -o "$PNG_FILE" 2>/dev/null; then
            PNG_SIZE=$(du -h "$PNG_FILE" | cut -f1)
            echo -e "${GREEN}PNG exported: $PNG_FILE (${PNG_SIZE})${NC}"
        else
            echo -e "${RED}PNG export failed${NC}"
            exit 1
        fi
    elif [ -f "${SKILL_DIR}/scripts/render-png.mjs" ] && [ -d "${SKILL_DIR}/node_modules/@resvg/resvg-js" ]; then
        if node "${SKILL_DIR}/scripts/render-png.mjs" "$SVG_FILE" "$PNG_FILE" "$WIDTH" 2>/dev/null; then
            PNG_SIZE=$(du -h "$PNG_FILE" | cut -f1)
            echo -e "${GREEN}PNG exported with resvg-js: $PNG_FILE (${PNG_SIZE})${NC}"
        else
            echo -e "${RED}PNG export failed via resvg-js${NC}"
            exit 1
        fi
    else
        echo -e "${RED}Error: no PNG renderer found${NC}"
        echo "Install one of:"
        echo "  1) rsvg-convert (system package)"
        echo "  2) npm install @resvg/resvg-js (inside the skill directory)"
        exit 1
    fi
else
    echo -e "${YELLOW}SVG file not found. Generate it first with Claude Code.${NC}"
    exit 1
fi

echo -e "\n${GREEN}Done${NC}"
