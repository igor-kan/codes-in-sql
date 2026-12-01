# Pythagorean Triple Enumeration over a Bounded Integer Range (`pythagorean_triples_d64`)

> Category: **Recreational Number Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Enumerates every strictly increasing triple a < b < c up to the configured bound whose squared legs equal the squared hypotenuse, surfacing the complete classical Pythagorean set for that range.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N^3) ordered join over the bounded integer ladder evaluating the quadratic identity` |
| **Space Complexity** | `O(N^3) candidate tuple stream` |

## Mathematical & Safety Invariants

- Every emitted triple satisfies a < b < c, a*a + b*b = c*c, and c never exceeds the configured bound.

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
