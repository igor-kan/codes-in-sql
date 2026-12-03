# Three-Digit Narcissistic Cube-Sum Number Filter (`armstrong_cube_digits_d65`)

> Category: **Recreational Number Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Generates every three-digit integer up to the configured bound and retains those whose hundreds, tens, and units digits each cubed sum back to the original number.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) single filtered scan of the three-digit ladder` |
| **Space Complexity** | `O(N) candidate row stream` |

## Mathematical & Safety Invariants

- Every emitted Armstrong number equals the cube sum of its three decimal digits and lies inside the configured range.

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
