# Recursive Binomial Coefficient Generation via Pascal Multiplicative Recurrence (`pascal_binomial_row_d63`)

> Category: **Combinatorial Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Generates every binomial coefficient C(n, k) for the configured row orders through the exact multiplicative recurrence C(n, k+1) = C(n, k) * (n - k) / (k + 1).

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^2) recursive per-row coefficient expansion` |
| **Space Complexity** | `O(N^2) triangle rows` |

## Mathematical & Safety Invariants

- Every generated row is palindromic and contains exactly n + 1 coefficients.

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
