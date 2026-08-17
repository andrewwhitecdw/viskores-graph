#!/usr/bin/env bash
set -euo pipefail
file="src/viskores_graph/ExecutionGraph.cpp"

# Ensure no C-style MapperNode casts remain in ExecutionGraph.cpp.
if grep -nE '\(MapperNode\s*\*' "$file"; then
  exit 1
fi
