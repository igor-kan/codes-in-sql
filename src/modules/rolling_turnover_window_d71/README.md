# Three-Day Rolling Inventory Turnover Ratio Analyzer (`rolling_turnover_window_d71`)

> Category: **Operations Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Builds a three-day trailing cost-of-goods total and average inventory balance per day and divides them to emit a rolling inventory turnover ratio.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) ordered three-row framed rolling sum and average ratio` |
| **Space Complexity** | `O(N) one turnover row per trading day` |

## Mathematical & Safety Invariants

- Every rolling turnover value is strictly positive and the final window sums the last three daily cost values.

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
