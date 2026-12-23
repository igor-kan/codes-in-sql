# Promotion Coupon Distribution and Redemption Rate Analyzer (`coupon_redemption_rate_d73`)

> Category: **Retail Marketing Analytics** | Language: **SQL (ANSI / SQLite3)**

## Overview

Aggregates issued coupons and redemption flags per campaign to compute redemption percentage and unredeemed coupon liability.

## Complexity Guarantees

| Metric | Asymptotic Bound |
| :--- | :--- |
| **Time Complexity** | `O(N) grouped coupon issue and redemption flag aggregation per campaign` |
| **Space Complexity** | `O(P) one campaign summary row per promotion` |

## Mathematical & Safety Invariants

- Redeemed coupons never exceed issued coupons and redemption percentage stays between zero and one hundred.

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
