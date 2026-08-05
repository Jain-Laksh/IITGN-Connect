# Module A: Mini Database Engine with ACID Transactions

This module implements a small database engine backed by a B+ Tree and extended with transaction support, write-ahead logging, crash recovery, and isolation control. The storage layer stays fully in-memory and every table is managed through the custom database core.

## Overview

Module A supports:

- B+ Tree indexing with leaf chaining
- exact search and range queries
- table CRUD operations and schema validation
- transaction begin, commit, and rollback
- WAL-based recovery for committed and incomplete transactions
- database-level locking for isolation
- ACID verification through dedicated test scripts

## Project Structure

```text
ModuleA/
├── app.py
├── routes.py
├── requirements.txt
├── report.ipynb
├── report_images/
├── database/
│   ├── __init__.py
│   ├── bplustree.py
│   ├── bruteforce.py
│   ├── db_manager.py
│   ├── table.py
│   └── transaction.py
└── test/
    ├── Atomicity.py
    ├── Consistency.py
    ├── Durability.py
    ├── Isolation.py
    └── multi_relation_transaction_demo.py
```

## Core Files

- [database/bplustree.py](database/bplustree.py) handles inserts, deletes, searches, and range queries.
- [database/table.py](database/table.py) enforces validation and routes table operations to the tree.
- [database/db_manager.py](database/db_manager.py) owns the database registry and isolation lock.
- [database/transaction.py](database/transaction.py) adds WAL logging, recovery, and transaction lifecycle management.
- [routes.py](routes.py) exposes the Flask API for database and transaction operations.

## Running the Module

Install dependencies and run the application from the repository root:

```powershell
cd ModuleA
pip install -r requirements.txt
py app.py
```

## ACID Tests

Run the validation scripts from the repository root:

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

## Data Integrity and Recovery

The database layer enforces primary-key uniqueness, non-negative fields, and reference checks where configured. Every transaction writes a WAL record before commit, and recovery replays committed entries while undoing incomplete work. That keeps the B+ Tree consistent across crashes and restarts.

## Report and Visuals

- `report.ipynb` contains the benchmark notebook and tree visualizations.
- `report_images/` stores the exported charts and rendered diagrams.

## Notes

- Graphviz is required only for tree rendering in the notebook.
- The B+ Tree is the only record store used by the module.
