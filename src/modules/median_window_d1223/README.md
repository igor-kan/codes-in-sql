# Exact Grouped Median via Symmetric Window Row-Numbering (`median_window_d1223`)

> Category: **Statistical SQL** | Language: **SQL (ANSI / SQLite3)**

## Overview

Computes exact sample medians per group for both odd and even group cardinalities using ROW_NUMBER and COUNT window functions.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) partitioned sort and middle-rank average` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Matches exact middle value for odd groups and average of two middle values for even groups.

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
