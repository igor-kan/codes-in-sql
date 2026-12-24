# Trailing Three-Point Simple Moving Average Signal View (`moving_avg5_d1224`)

> Category: **Time-Series SQL** | Language: **SQL (ANSI / SQLite3)**

## Overview

Smooths noisy sensor readings using a causal trailing 3-sample window frame bounded by current-row min and max.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) ROWS BETWEEN 2 PRECEDING AND CURRENT ROW` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Moving average lies strictly between trailing min and trailing max.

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
