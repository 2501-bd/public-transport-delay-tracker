# Public Transport Timetable & Delay Tracker

## Overview
A Bash-based data processing project that analyses public transport timetable and arrival data, calculates delays, generates reports and charts, and supports delay alerts and automated pipeline execution.

## Project Modules
1. **Data Ingestion** – collects timetable and live update data.
2. **Delay Processing** – calculates arrival delays and classifies records.
3. **Reports & Charts** – generates summary statistics, route-wise charts, and an HTML dashboard.
4. **Alerts** – identifies and logs major delays.
5. **Logging & Automation** – runs the modules through an integrated pipeline and records execution logs.

## Project Structure
- `data/` – input and processed datasets
- `scripts/` – Bash scripts and GNUplot chart definitions
- `reports/` – generated CSV reports, HTML dashboard, and charts
- `logs/` – alert and pipeline logs
- `config/` – project configuration
- `tests/` – test cases and sample data
- `docs/` – project documentation

## Running the Project

Run the complete pipeline from the project root:

```bash
bash scripts/run_pipeline.sh
```

The pipeline executes data ingestion, delay processing, report generation, dashboard generation, and alert generation in sequence.

### Generate Reports and Dashboard Separately

To generate the summary report:

```bash
bash scripts/generate_report.sh
```

To generate the charts and HTML dashboard:

```bash
bash scripts/generate_dashboard.sh
```

## Generated Reports and Visualisations

The reporting module generates:

- `reports/summary_report.csv` – overall and route-wise delay statistics.
- `reports/daily_report.html` – HTML operations dashboard.
- `reports/charts/average_delay_by_route.png` – average delay comparison across routes.
- `reports/charts/record_counts_by_route.png` – on-time, delayed, and major-delay record counts by route.

### Viewing the Dashboard

After generating the dashboard, open `reports/daily_report.html` in a web browser.

The dashboard contains network performance summaries, route analytics, route-wise statistics, major-delay records, data ingestion counts, and pipeline activity.

## Requirements
- Bash
- GNU Awk
- GNUplot
- Standard Unix utilities such as `sort`, `find`, and `sed`

## Notes
- Run commands from the project root directory.
- Report generation requires valid processed data.
- The reporting module checks for required input files and a valid overall summary row.
- Major delays are classified at 15 minutes or more.
