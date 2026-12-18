# Demand-Driven Reorder Point and Safety Stock Trigger Engine (`inventory_reorder_point_d71`)

> Category: **Supply Chain Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Aggregates daily SKU demand into an average daily rate and compares total observed demand against a lead-time-scaled reorder point to flag replenishment needs.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) per-SKU demand aggregation with constant-time threshold comparison` |
| **Space Complexity** | `O(S) one summary row per SKU` |

## Mathematical & Safety Invariants

- Every SKU with demand below its lead-time reorder point is flagged for replenishment.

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
