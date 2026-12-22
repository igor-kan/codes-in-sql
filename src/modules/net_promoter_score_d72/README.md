# Segment Net Promoter Score Survey Classifier (`net_promoter_score_d72`)

> Category: **Customer Experience Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Classifies survey scores into promoter, passive, and detractor bands and computes each segment's Net Promoter Score on a -100 to 100 scale.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) single-pass grouped conditional aggregation over survey responses` |
| **Space Complexity** | `O(S) one NPS summary row per customer segment` |

## Mathematical & Safety Invariants

- Promoter and detractor counts never exceed total respondents and NPS lies between -100 and 100.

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
