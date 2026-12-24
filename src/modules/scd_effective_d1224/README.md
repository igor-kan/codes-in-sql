# Slowly Changing Dimension Type-2 Point-in-Time Lookup View (`scd_effective_d1224`)

> Category: **Data Warehousing** | Language: **SQL (ANSI / SQLite3)**

## Overview

Resolves historical entity attributes effective at any arbitrary query date using non-overlapping half-open SCD2 spans.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) half-open [valid_from, valid_to) effective interval join` |
| **Space Complexity** | `O(E)` |

## Mathematical & Safety Invariants

- Each query timestamp resolves to exactly one active attribute snapshot per entity.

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
