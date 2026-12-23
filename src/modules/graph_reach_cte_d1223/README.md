# Recursive CTE Directed Graph Minimum-Hop Reachability (`graph_reach_cte_d1223`)

> Category: **Graph SQL** | Language: **SQL (ANSI / SQLite3)**

## Overview

Computes minimum hop distance from root node 'A' across a directed graph tracking visited paths to avoid cycles.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(V + E) breadth-style cycle-safe path expansion` |
| **Space Complexity** | `O(V)` |

## Mathematical & Safety Invariants

- Reachable hop counts equal exact shortest unweighted path lengths.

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
