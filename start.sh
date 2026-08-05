#!/bin/bash
set -e

echo "=== 智旅云图 HF Spaces ==="
echo "Starting data ingestion..."
cd /app
python scripts/ingest_data.py

echo "Starting FastAPI server..."
exec uvicorn app.api.main:app --host 0.0.0.0 --port 7860
