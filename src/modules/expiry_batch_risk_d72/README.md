# Warehouse Batch Expiry Risk and FEFO Inventory Rollup (`expiry_batch_risk_d72`)

> Category: **Cold Chain Inventory Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Classifies stock batches as expired, near-expiry, or fresh relative to an observation day and rolls up warehouse-level at-risk inventory share for first-expired-first-out planning.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) per-batch expiry window classification and grouped quantity sum` |
| **Space Complexity** | `O(W) one expiration risk row per warehouse` |

## Mathematical & Safety Invariants

- Expired, near-expiry, and fresh quantities partition total warehouse stock and risk rate stays within zero and one.

## Module Architecture

| File | Lifecycle Role |
| :--- | :--- |
| `schema.sql` | Stage 01 |
| `errors.sql` | Stage 02 |
| `views.sql` | Stage 03 |
| `core.sql` | Stage 04 |
| `validation.sql` | Stage 05 |
| `fast_path.sql` | Stage 06 |
| `concurrent.sql` | Stage 07 |
| `invariants.sql` | Stage 08 |
| `unit_tests.sql` | Stage 09 |
| `property_tests.sql` | Stage 10 |
| `benchmark.sql` | Stage 11 |
| `README.md` | Stage 12 |

## Verification & Execution Example

```text
cat schema.sql errors.sql views.sql core.sql validation.sql fast_path.sql concurrent.sql invariants.sql unit_tests.sql property_tests.sql benchmark.sql | sqlite3 :memory:
```

---
© 2026 Igor Kan
