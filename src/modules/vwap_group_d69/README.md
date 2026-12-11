# Volume-Weighted Average Price Group Aggregator (`vwap_group_d69`)

> Category: **Financial Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Aggregates trade prints per symbol into a volume-weighted average price by dividing the summed price-times-quantity numerator by the total traded quantity, alongside trade count and total volume.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) single-pass weighted sum and quantity aggregation per symbol` |
| **Space Complexity** | `O(S) one row per distinct symbol` |

## Mathematical & Safety Invariants

- Every symbol VWAP lies between its minimum and maximum traded price and total quantity is strictly positive.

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
