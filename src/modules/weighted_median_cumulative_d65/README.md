# Cumulative-Weight Weighted Median Locator (`weighted_median_cumulative_d65`)

> Category: **Statistical Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Ranks each group's values by ascending order, accumulates item weights with a framed window, and reports the first value whose doubled cumulative weight reaches the group total as the weighted median.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) ordered cumulative weight window per group` |
| **Space Complexity** | `O(N) ranked rows` |

## Mathematical & Safety Invariants

- Every weighted median lies between the group minimum and maximum values and each group total weight is strictly positive.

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
