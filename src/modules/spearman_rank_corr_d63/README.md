# Spearman Rank-Order Correlation Squared-Difference Engine (`spearman_rank_corr_d63`)

> Category: **Statistical Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Assigns ascending ranks to paired observations per dataset and forms the exact integer numerator and denominator of the Spearman rank correlation from the sum of squared rank differences.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) dual window ranking and squared rank-gap aggregation` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- For every dataset the squared numerator never exceeds the squared denominator and the denominator is strictly positive.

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
