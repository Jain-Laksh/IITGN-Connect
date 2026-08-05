# IITGN Connect - Integrated Databases Project

**Course:** CS 432 - Databases, Semester II (2025-2026)
**Institute:** Indian Institute of Technology, Gandhinagar

This repository presents the IITGN Connect project as one integrated codebase with two clearly separated modules:

- **Module A** is a B+ Tree mini-database that supports indexing, CRUD operations, transaction logging, recovery, and ACID validation.
- **Module B** is the IITGN Connect full-stack social platform with MySQL, Flask, React, RBAC, audit logging, SQL optimization, and multi-user stress testing.

## Group Members

- Laksh Jain
- Rudra Pratap Singh
- Parthiv Patel
- Shriniket Behera
- Ridham Patel

## Video Demonstrations

| Demo | Video Link |
|------|------------|
| Module A - B+ Tree platform | [Video demonstration](https://drive.google.com/drive/folders/1HJs62tBiE9XlmxV4MTucJ4PWPoslqRhc?usp=sharing) |
| Module B - IITGN Connect platform | [Video demonstration](https://www.youtube.com/watch?v=QTxnMOmavAc) |
| Module A - ACID validation | [Video demonstration](https://canva.link/xhn5uioz093wiko) |
| Module B - API and stress testing | [Video demonstration](https://drive.google.com/drive/folders/1JIU-ww6tLI8o2geELsPQ9wfkWjCJDl0t?usp=sharing) |

## Repository Layout

```text
IITGN-Connect-Merged/
├── ModuleA/
│   ├── app.py
│   ├── routes.py
│   ├── database/
│   ├── test/
│   ├── report.ipynb
│   ├── report_images/
│   └── README.md
│
├── ModuleB/
│   ├── IITGN-Connect-App/
│   │   ├── app/
│   │   ├── logs/
│   │   ├── report.ipynb
│   │   ├── report_images/
│   │   ├── requirements.txt
│   │   └── sql/
│   ├── stress_tests/
│   ├── run_tests.sh
│   └── README.md
│
├── assignment3_report.pdf
└── README.md
```

## Module A

Module A implements a custom database core built around a B+ Tree. It includes exact search, range queries, record storage, a Flask API wrapper, and a transaction layer with write-ahead logging and crash recovery.

Highlights:

- B+ Tree indexing with leaf chaining for efficient range scans
- Table validation and CRUD operations
- Transaction begin, commit, and rollback support
- WAL-based recovery for durability and atomicity
- Isolation via a database-level lock
- ACID test scripts for consistency, rollback, and recovery checks

Key files:

- [ModuleA/database/bplustree.py](ModuleA/database/bplustree.py)
- [ModuleA/database/table.py](ModuleA/database/table.py)
- [ModuleA/database/db_manager.py](ModuleA/database/db_manager.py)
- [ModuleA/database/transaction.py](ModuleA/database/transaction.py)
- [ModuleA/app.py](ModuleA/app.py)
- [ModuleA/routes.py](ModuleA/routes.py)
- [ModuleA/test](ModuleA/test)

Run the module from the repository root:

```powershell
$env:PYTHONPATH = (Get-Location).Path
py ModuleA/test/Atomicity.py --mode crash
py ModuleA/test/Atomicity.py --mode verify
py ModuleA/test/Consistency.py
py ModuleA/test/Isolation.py
py ModuleA/test/Durability.py
py ModuleA/test/multi_relation_transaction_demo.py --mode commit
py ModuleA/test/multi_relation_transaction_demo.py --mode verify
```

## Module B

Module B contains the IITGN Connect application and its validation tooling. The application includes authentication, RBAC, profile management, groups, jobs, polls, attendance, admin tools, audit logging, and optimized SQL queries. The accompanying stress harness exercises concurrent usage, failure handling, and load behavior.

Key paths:

- [ModuleB/IITGN-Connect-App/app/backend/app.py](ModuleB/IITGN-Connect-App/app/backend/app.py)
- [ModuleB/IITGN-Connect-App/app/backend/routes](ModuleB/IITGN-Connect-App/app/backend/routes)
- [ModuleB/IITGN-Connect-App/app/iitgn-connect](ModuleB/IITGN-Connect-App/app/iitgn-connect)
- [ModuleB/IITGN-Connect-App/sql/schema.sql](ModuleB/IITGN-Connect-App/sql/schema.sql)
- [ModuleB/IITGN-Connect-App/sql/indexes.sql](ModuleB/IITGN-Connect-App/sql/indexes.sql)
- [ModuleB/stress_tests/module_b_stress.py](ModuleB/stress_tests/module_b_stress.py)
- [ModuleB/stress_tests/locustfile.py](ModuleB/stress_tests/locustfile.py)

Typical run sequence:

```powershell
cd ModuleB/IITGN-Connect-App/app/backend
py seed.py
py app.py
```

In another terminal:

```powershell
py ModuleB/stress_tests/module_b_stress.py --base-url http://localhost:5001
```

For Locust-based load testing:

```powershell
locust -f ModuleB/stress_tests/locustfile.py --host http://localhost:5001 --headless -u 100 -r 25 --run-time 20s --stop-timeout 5 --csv ModuleB/stress_tests/locust_module_b_small --only-summary
```
