# Recursive Collatz Stopping-Step Counter (`collatz_steps_d68`)

> Category: **Number Theory Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Advances each start value through the even-halving and odd-tripling Collatz recurrence until it reaches one and reports the number of transformation steps required.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(L) recursive halving and tripling recurrence for a chain of length L` |
| **Space Complexity** | `O(L) recursion rows per start value` |

## Mathematical & Safety Invariants

- One needs zero steps, six needs eight, and twenty seven needs one hundred and eleven.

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
