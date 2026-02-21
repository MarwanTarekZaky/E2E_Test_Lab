
#!/usr/bin/env bash
set -euo pipefail

# Robot
python -m venv .venv && source .venv/bin/activate
pip install -r robot/requirements.txt
robot -d artifacts robot/suites || true

# Playwright
pushd playwright
npm i
npx playwright install --with-deps
npx playwright test --reporter=line || true
popd

# k6 via Docker
RAG_API_BASE=${RAG_API_BASE:-http://localhost:8086}
docker run --rm -i -e RAG_API_BASE=$RAG_API_BASE grafana/k6 run - < k6/load.js || true
