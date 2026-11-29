# Largest-Remainder Seat Apportionment with Ranked Fractional Transfers (`hamilton_apportionment_d62`)

> Category: **Electoral Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Allocates a fixed seat count across parties by integer quota floors, then transfers the leftover seats to the largest fractional remainders in deterministic rank order.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(P log P) window ranking of fractional remainders over parties` |
| **Space Complexity** | `O(P)` |

## Mathematical & Safety Invariants

- Allocated seats always sum to the seat total and no party receives fewer seats than its integer quota.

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
