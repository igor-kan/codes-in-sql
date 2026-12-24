# Market-Basket Unordered Item Co-Occurrence Affinity View (`basket_pairs_d1224`)

> Category: **Retail Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Counts unordered item pairs co-purchased inside identical orders enforcing canonical lexicographic order item_a < item_b.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(sum |basket|^2) canonical upper-triangle self join` |
| **Space Complexity** | `O(P)` |

## Mathematical & Safety Invariants

- No duplicate mirrored pairs (B, A) or self-pairs (A, A) appear in results.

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
