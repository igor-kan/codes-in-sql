# Latest-Version Entity Deduplication with Tie-Break Sequence (`dedup_latest_d1223`)

> Category: **Data Engineering SQL** | Language: **SQL (ANSI / SQLite3)**

## Overview

Selects exactly one latest snapshot row per entity key deterministically breaking equal-timestamp ties by sequence ID.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N log N) ROW_NUMBER partitioning over (entity, ts DESC, seq DESC)` |
| **Space Complexity** | `O(N)` |

## Mathematical & Safety Invariants

- Each entity appears exactly once carrying the maximal (ts, seq) payload.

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
