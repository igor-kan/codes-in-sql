# Lag-Based Month-Over-Month Revenue Growth Rate (`month_over_month_growth_d70`)

> Category: **Financial Time Series** | Language: **SQL (ANSI / SQLite3)**

## Overview

Computes the month-over-month revenue growth rate for each monthly observation by lagging the prior month revenue within an ordered window and dividing the difference by that prior value.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) ordered LAG window difference and ratio` |
| **Space Complexity** | `O(N) one growth row per monthly observation` |

## Mathematical & Safety Invariants

- The first month has no prior revenue and every later growth sign matches the direction of revenue change.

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
