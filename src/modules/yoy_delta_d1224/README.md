# Year-over-Year LAG Period Growth Rate Calculator (`yoy_delta_d1224`)

> Category: **Time-Series SQL** | Language: **SQL (ANSI / SQLite3)**

## Overview

Computes year-over-year absolute change and percentage growth across product segments using SQL LAG().

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) partitioned LAG() comparison` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- First observed year carries NULL YoY growth while subsequent years reflect exact percent change.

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
