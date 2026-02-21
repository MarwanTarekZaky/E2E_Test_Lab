
# E2E Test Lab — Robot Framework + Playwright + k6

Unified end‑to‑end test lab targeting your portfolio services. This repo includes:

- **Robot Framework** API suites (health & basic flows) for your **RAG** and **Telemetry** APIs.
- **Playwright** UI smoke tests for **SaaS Starter**, **Telemetry Dashboard**, and **RAG** frontends.
- **k6** performance test for the **RAG API** chat/search endpoints with thresholds.
- **GitHub Actions** workflow to run everything on each push.

> All targets are configurable via environment variables so you can point the same lab at local or deployed URLs.

## Targets (defaults)
- **RAG API**: `http://localhost:8086`
- **Telemetry API**: `http://localhost:8090`
- **SaaS Web**: `http://localhost:3000`
- **Telemetry Web**: `http://localhost:5173`
- **RAG Web**: `http://localhost:5175`

Set via env vars when running:
```
RAG_API_BASE, TELEMETRY_API_BASE, SAAS_WEB, TELEMETRY_WEB, RAG_WEB
```

## Quick start
```bash
# 1) Install Robot deps
python -m venv .venv && source .venv/bin/activate
pip install -r robot/requirements.txt

# 2) Run Robot API suites
robot -d artifacts robot/suites

# 3) Playwright UI tests
cd playwright
npm i
npx playwright install --with-deps
npx playwright test --reporter=line

# 4) k6 perf test (requires Docker or k6 locally)
# with Docker (recommended)
RAG_API_BASE=${RAG_API_BASE:-http://localhost:8086} \
  docker run --rm -i -e RAG_API_BASE=$RAG_API_BASE grafana/k6 run - < k6/load.js

# or k6 locally
k6 run k6/load.js
```

## GitHub Actions CI
- See `.github/workflows/e2e.yml`: installs Robot/Node, runs Robot + Playwright, then k6 in a container; collects artifacts.

## Artifacts
- Robot: `artifacts/report.html`, `log.html`, `output.xml`
- Playwright: HTML report under `playwright/playwright-report`
- k6: Summary printed to stdout; you can extend to JSON output.

---
