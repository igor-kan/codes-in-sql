# Clinic Appointment No-Show and Completion Rate Rollup (`clinic_no_show_rate_d73`)

> Category: **Healthcare Operations Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Classifies scheduled clinic appointments as attended, cancelled, or no-show and computes each clinic's no-show percentage over completed bookings.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) grouped appointment status classification per clinic` |
| **Space Complexity** | `O(C) one attendance summary row per clinic` |

## Mathematical & Safety Invariants

- Attended plus no-show appointments never exceed total scheduled appointments and no-show percentage stays in zero to one hundred.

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
