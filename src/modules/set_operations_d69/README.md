# Relational Set Union Intersection and Difference Kit (`set_operations_d69`)

> Category: **Relational Algebra** | Language: **SQL (ANSI / SQLite3)**

## Overview

Combines two distinct integer relations through SQL set union, intersection, and left difference, tagging each surviving value with the operator that produced it for a single auditable result set.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O((A + B) log (A + B)) sorted set merge operators` |
| **Space Complexity** | `O(A + B) distinct value rows` |

## Mathematical & Safety Invariants

- The union size equals intersection plus both differences and every intersection member also appears in the union.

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
