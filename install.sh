#!/bin/bash
#
# install residency skills for claude code
#
# usage:
#   ./install.sh /path/to/your/project    # project-level install
#   ./install.sh --global                  # global install (~/.claude/skills/)
#   ./install.sh                           # prints usage
#

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/.claude/skills"

if [ ! -d "$SKILLS_SRC" ]; then
  echo "error: skills directory not found at $SKILLS_SRC"
  echo "are you running this from the repo root?"
  exit 1
fi

show_usage() {
  echo "usage:"
  echo "  ./install.sh /path/to/your/project    install skills into a project"
  echo "  ./install.sh --global                  install skills globally (~/.claude/skills/)"
  echo ""
  echo "skills installed:"
  echo "  residency-copy    brand voice copywriting"
  echo "  design            glassmorphism design system"
  echo "  coding            7-phase coding methodology"
}

if [ $# -eq 0 ]; then
  show_usage
  exit 0
fi

if [ "$1" = "--global" ]; then
  TARGET="$HOME/.claude/skills"
elif [ "$1" = "--help" ] || [ "$1" = "-h" ]; then
  show_usage
  exit 0
else
  TARGET="$1/.claude/skills"
fi

# check target parent exists
if [ "$1" != "--global" ] && [ ! -d "$1" ]; then
  echo "error: target directory '$1' does not exist"
  exit 1
fi

mkdir -p "$TARGET"

# copy each skill
for skill_dir in "$SKILLS_SRC"/*/; do
  skill_name="$(basename "$skill_dir")"

  if [ -d "$TARGET/$skill_name" ]; then
    echo "updating: $skill_name"
    rm -rf "$TARGET/$skill_name"
  else
    echo "installing: $skill_name"
  fi

  cp -r "$skill_dir" "$TARGET/$skill_name"
done

echo ""
echo "done. installed 3 skills to $TARGET"
echo ""
echo "skills will activate automatically in your next claude code session."

# check for pdf tool setup
if [ ! -d "$SCRIPT_DIR/tools/node_modules" ]; then
  echo ""
  echo "note: pdf conversion for the design skill requires additional setup."
  echo "run 'cd $SCRIPT_DIR/tools && npm install && npx playwright install chromium'"
  echo "to enable html-to-pdf conversion. this is optional."
fi
