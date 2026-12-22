# Agile Sprint Commitment Reliability and Missed Goal Rate (`sprint_predictability_d72`)

> Category: **Software Delivery Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Rolls up committed versus completed story points by team to measure average sprint completion ratio and the fraction of missed sprint goals.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) grouped sprint commitment and completion aggregation` |
| **Space Complexity** | `O(T) one delivery summary row per team` |

## Mathematical & Safety Invariants

- Completed points per sprint can exceed commitment but missed-goal count never exceeds total sprints.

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
