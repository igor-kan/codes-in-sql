# Recursive Compound Interest Balance Schedule Builder (`compound_interest_d68`)

> Category: **Financial Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Projects the year-by-year balance of an account under a fixed compound interest rate by recursively reinvesting the previous balance and exposing the full schedule for terminal and starting balance audit.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(Y) recursive annual balance growth for Y periods` |
| **Space Complexity** | `O(Y) schedule rows per account` |

## Mathematical & Safety Invariants

- Every schedule starts at the principal, grows monotonically for a positive rate, and the final balance matches the closed-form compound formula.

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
