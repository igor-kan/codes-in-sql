# Trial-Division Prime Membership Classifier (`prime_trial_division_d69`)

> Category: **Number Theory Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Scans every proper divisor candidate below each input value through a recursive CTE, flags any exact divisor, and classifies the value as prime when no proper divisor exists.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) recursive candidate divisor enumeration per input value` |
| **Space Complexity** | `O(N) candidate divisor rows per value` |

## Mathematical & Safety Invariants

- Values two and three classify as prime, composite values have a proper divisor, and no value below two is admitted.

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
