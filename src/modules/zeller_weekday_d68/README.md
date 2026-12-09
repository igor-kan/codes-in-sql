# Zeller Congruence Calendar Weekday Resolver (`zeller_weekday_d68`)

> Category: **Calendar Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Maps each Gregorian calendar date to a weekday by adjusting January and February into the prior year, evaluating Zeller's congruence with integer arithmetic, and translating the remainder into a day name.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) integer month adjustment and congruence evaluation per date` |
| **Space Complexity** | `O(N) resulting date rows` |

## Mathematical & Safety Invariants

- Every remainder lies between zero and six and the four fixed reference dates resolve to their known weekdays.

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
