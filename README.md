# CivicSense AI — Smart Civic Issue Management & Risk Intelligence System

AI-powered civic issue reporting and risk assessment platform using **Flask**, **MySQL (TiDB Cloud)**, **YOLOv8 ONNX Runtime**, and **OpenCV**.

## Features
- **Unified Access Gateway (`/`)**: Public Citizen Login, Registration, Admin Login, and Instant AI Issue & Risk Scanner on one page.
- **Lightweight ONNX AI Engine**: Runs custom YOLOv8 pothole detection (`best.onnx` via `onnxruntime`, ~180 MB RAM — zero PyTorch needed in production!) + OpenCV visual scene analysis for water leaks, garbage, drainage, street lights, traffic signals, and cracks.
- **Transparent Risk % Scoring**: Calculates `0–100%` risk score, priority level (`CRITICAL`, `HIGH`, `MEDIUM`, `LOW`), department routing, and SLA target.
- **Citizen & Admin Dashboards**: GPS/Leaflet maps, Chart.js analytics, notifications, audit logs, before/after AI verification, and CSV export.

## Cloud Stack (100% Free Forever)
- **Database**: TiDB Cloud Starter (MySQL-compatible, `civicsense-db`, TLS enabled)
- **Server**: Render Free Web Service (Docker + Gunicorn + ONNX Runtime)

## Required Environment Variables
- `SECRET_KEY`
- `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASSWORD`, `DB_NAME`
- `DB_SSL=1`
