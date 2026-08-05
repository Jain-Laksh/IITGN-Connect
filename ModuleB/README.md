# Module B: IITGN Connect Platform and Stress Testing

Module B contains the IITGN Connect application together with the stress-testing tools used to validate concurrency, rollback behavior, and load performance.

## Overview

This module includes:

- a Flask backend with raw SQL helpers, authentication, RBAC, audit logging, and route blueprints
- a React frontend built with Vite and React Router
- a MySQL schema with indexes and reporting assets
- custom stress tests and Locust-based load tests

## Project Structure

```text
ModuleB/
├── IITGN-Connect-App/
│   ├── app/
│   │   ├── backend/
│   │   └── iitgn-connect/
│   ├── logs/
│   ├── report.ipynb
│   ├── report_images/
│   ├── requirements.txt
│   ├── sql/
│   └── docker-compose.yml
├── stress_tests/
│   ├── module_b_stress.py
│   ├── locustfile.py
│   └── module_b_results.json
├── run_tests.sh
└── README.md
```

## Application Capabilities

- JWT-based authentication with OTP-backed account flows
- role-based access control for admin and member actions
- social features such as posts, comments, likes, groups, polls, jobs, attendance, and profiles
- audit logging for unauthorized access and direct database activity
- SQL indexing and benchmarking for common feed and search queries

## Key Paths

- [IITGN-Connect-App/app/backend/app.py](IITGN-Connect-App/app/backend/app.py)
- [IITGN-Connect-App/app/backend/routes](IITGN-Connect-App/app/backend/routes)
- [IITGN-Connect-App/app/backend/benchmark.py](IITGN-Connect-App/app/backend/benchmark.py)
- [IITGN-Connect-App/app/iitgn-connect](IITGN-Connect-App/app/iitgn-connect)
- [IITGN-Connect-App/sql/schema.sql](IITGN-Connect-App/sql/schema.sql)
- [IITGN-Connect-App/sql/indexes.sql](IITGN-Connect-App/sql/indexes.sql)
- [stress_tests/module_b_stress.py](stress_tests/module_b_stress.py)
- [stress_tests/locustfile.py](stress_tests/locustfile.py)

## Running the Application

Start the backend:

```powershell
cd ModuleB/IITGN-Connect-App/app/backend
py seed.py
py app.py
```

Start the frontend in another terminal:

```powershell
cd ModuleB/IITGN-Connect-App/app/iitgn-connect
npm install
npm run dev
```

## Stress Testing

Run the custom harness from the repository root:

```powershell
py ModuleB/stress_tests/module_b_stress.py --base-url http://localhost:5001
```

Run the Locust profile:

```powershell
locust -f ModuleB/stress_tests/locustfile.py --host http://localhost:5001 --headless -u 100 -r 25 --run-time 20s --stop-timeout 5 --csv ModuleB/stress_tests/locust_module_b_small --only-summary
```

## Report Assets

- `IITGN-Connect-App/report.ipynb` contains the optimization and EXPLAIN analysis.
- `IITGN-Connect-App/report_images/` stores the exported benchmark charts.
- `IITGN-Connect-App/logs/` stores audit log output.

## Notes

- The application code is kept in one canonical tree under `IITGN-Connect-App/`.
- The stress-testing tools are separate so the correctness and performance validation steps remain reproducible.