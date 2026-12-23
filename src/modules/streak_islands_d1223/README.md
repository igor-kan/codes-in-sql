# Consecutive Daily Activity Streak Islands-and-Gaps Detector (`streak_islands_d1223`)

> Category: **Event Stream SQL** | Language: **SQL (ANSI / SQLite3)**

## Overview

Identifies contiguous day-number user login streaks via (day_num - ROW_NUMBER()) island invariant.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) row-number difference island grouping` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Maximum streak length matches exact count of consecutive day values.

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
