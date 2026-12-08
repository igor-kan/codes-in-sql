# Collatz Hailstone Walk Step Count and Peak Value Tracker (`collatz_convergence_d66`)

> Category: **Recreational Number Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Iterates the parity-driven Collatz transition for each seed until it reaches one, then reports the number of halt steps and the maximum value encountered along the walk.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K * L) recursive halt-step walk for K seeds with L path length` |
| **Space Complexity** | `O(K * L) generated walk history rows` |

## Mathematical & Safety Invariants

- Every seed records a non-negative halt step count and its peak value is at least the seed itself.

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
