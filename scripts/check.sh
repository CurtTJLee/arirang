#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

# 1. 셸 스크립트 문법 검사
for f in .githooks/* scripts/*.sh; do bash -n "$f"; done

# 2. 백엔드(FastAPI) 검사 (pyproject.toml 존재 시)
if [ -f "backend/pyproject.toml" ]; then
  (cd backend && uv run ruff check . && uv run pytest)
fi

# 3. 프론트엔드 빌드 검사 (package.json 존재 시)
if [ -f "frontend/package.json" ]; then
  (cd frontend && npm run lint && npm run build)
fi

echo "ALL CHECKS PASSED"
