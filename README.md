# Linux Log Monitor

A Bash toolkit that inspects a Linux application log, counts INFI, WARNING and ERRORS entries, extracts error details, and saves a report.

## Project Structure
-logs/application.log - sample application log
-scripts/analyse_logs.sh - automation script
- reports/ - generated reports

## Tools Practised
head, tail, less, grep, sed, awk, sort, uniq, wc, cut, paste, pipes

##how to Run
chmod +x scripts/analyse_logs.sh
cat reports/analysis-report.txt

## Sample Result
Total log entries: 13
INFO entries: 6
WARNING entries: 6
cat > README.md << 'EOF'
# Linux Log Monitor

A Bash toolkit that inspects a Linux application log, counts INFI, WARNING and ERRORS entries, extracts error details, and saves a report.

## Project Structure
-logs/application.log - sample application log
-scripts/analyse_logs.sh - automation script
- reports/ - generated reports

## Tools Practised
head, tail, less, grep, sed, awk, sort, uniq, wc, cut, paste, pipes

##how to Run
chmod +x scripts/analyse_logs.sh
cat reports/analysis-report.txt

## Sample Result
Total log entries: 13
INFO entries: 6
WARNING entries: 2
ERROR entries: 5
