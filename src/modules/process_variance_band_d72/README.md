# Manufacturing Line Process Mean and Variance Control Band (`process_variance_band_d72`)

> Category: **Quality Engineering** | Language: **SQL (ANSI / SQLite3)**

## Overview

Computes each production line's mean, population variance, spread, and out-of-tolerance observation count from dimensional measurements.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) grouped raw moments with constant-time tolerance flagging` |
| **Space Complexity** | `O(L) one process summary row per production line` |

## Mathematical & Safety Invariants

- Population variance is nonnegative and the out-of-tolerance count never exceeds total measurements.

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
