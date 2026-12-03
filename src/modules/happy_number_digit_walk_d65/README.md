# Happy Number Digit-Square Walk Classifier (`happy_number_digit_walk_d65`)

> Category: **Recreational Number Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Iterates the sum of squared decimal digits for each input until it reaches one or enters the known unhappy cycle anchor four, then classifies each input as happy or unhappy with its iteration count.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(K * D) bounded digit-square iterations for K inputs with D digits` |
| **Space Complexity** | `O(K * K) walk history rows` |

## Mathematical & Safety Invariants

- Every classification flag is zero or one and each input is assigned exactly one walk result.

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
