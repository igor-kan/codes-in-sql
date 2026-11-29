# Ordinary Least Squares Slope Normal-Equation Ratio Engine (`ols_slope_normal_d62`)

> Category: **Statistical Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Aggregates count, coordinate sums, and cross-products per series and forms the exact integer numerator and denominator of the least-squares slope from the normal equations.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) grouped moment aggregation over regression points` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- The slope denominator is strictly positive for every series with at least two distinct abscissae.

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
