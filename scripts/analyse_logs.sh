#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOG_FILE="$PROJECT_DIR/logs/application.log"
REPORT_DIR="$PROJECT_DIR/reports"

if [[ ! -f "$LOG_FILE" ]]; then
echo "log file not found: $LOG_FILE" >&2
exit 1
fi

mkdir -p "$REPORT_DIR"

TOTAL_LINES=$(wc -l < "$LOG_FILE")
INFO_COUNT=$(grep -c '^[^|]*|INFO|' "$LOG_FILE" || true)
WARNING_COUNT=$(grep -c '^[^|]*|WARNING|' "$LOG_FILE" || true)
ERROR_COUNT=$(grep -c '^[^|]*|ERROR|' "$LOG_FILE" || true)

{
echo "APPLICATION LOG ANALYSIS"
echo "generated: $(date)"
echo
echo "Total log entries: $TOTAL_LINES"
echo "INFO entries: $INFO_COUNT"
echo "WARNING entries: $WARNING_COUNT"
echo "ERROR entries: $ERROR_COUNT"
echo
echo "ERROR DETAILS"
grep '^[^|]*|ERROR|' "$LOG_FILE" || true
echo
echo "REPEATED ERROR LINES"
grep '^[^|]*|ERROR|' "$LOG_FILE" | sort | uniq -c || true
} > "$REPORT_DIR/analysis-report.txt"

echo "Analysis complete."
echo "Reort saved to: $REPORT_DIR/analyis-report.txt"

