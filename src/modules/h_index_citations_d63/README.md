# Hirsch h-Index Threshold Ranking Over Citation Counts (`h_index_citations_d63`)

> Category: **Bibliometric Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Ranks every publication by descending citation count within its researcher and reports the largest rank r for which at least r papers hold r or more citations.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(P log P) descending citation ranking per researcher` |
| **Space Complexity** | `O(P)` |

## Mathematical & Safety Invariants

- Every h-index is non-negative and never exceeds the researcher's publication count.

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
