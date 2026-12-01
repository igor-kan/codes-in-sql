# Recursive Catalan Number Recurrence Generator (`catalan_sequence_d64`)

> Category: **Combinatorial Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Generates every Catalan number C(n) for the configured maximum order through the exact multiplicative recurrence C(n+1) = C(n) * 2 * (2n + 1) / (n + 2) inside a recursive CTE.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) single-pass recursive multiplicative recurrence` |
| **Space Complexity** | `O(N) generated sequence rows` |

## Mathematical & Safety Invariants

- Every generated Catalan number is strictly positive and the sequence strictly increases for all orders above one.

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
