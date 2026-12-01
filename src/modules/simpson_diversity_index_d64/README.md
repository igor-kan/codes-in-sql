# Simpson Species Diversity Index Aggregator (`simpson_diversity_index_d64`)

> Category: **Ecological Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Computes Simpson concentration from each site's species abundances as the sum of ordered pairs n(n-1) normalised by the total ordered pair count N(N-1), yielding a scaled dominance index in the zero-to-one-thousand range.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) grouped pair-count aggregation per site with constant-time ratio formation` |
| **Space Complexity** | `O(S) per-site species buckets` |

## Mathematical & Safety Invariants

- Every scaled index lies between zero and one thousand, the ordered-pair numerator never exceeds N(N-1), and a monoculture saturates at one thousand.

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
