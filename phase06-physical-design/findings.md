# Phase 6 - Optimization Findings

## Benchmark comparison

Result caching was disabled and the Lab 6 resubmission excluded Run 1. Runs 2 and 3 are the reported comparison runs.

| Query | Before Run 2 | Before Run 3 | After Run 2 | After Run 3 |
| --- | ---: | ---: | ---: | ---: |
| RFM / Query 1 | 665 ms | 177 ms | 319 ms | 521 ms |
| Category Performance / Query 2 | 896 ms | 121 ms | 132 ms | 184 ms |

## Verified conclusion

The before-and-after measurements are inconclusive. They vary considerably between runs and do not show a consistent, repeatable improvement across both queries. The category-performance query improved in both recorded after-runs, but the RFM/query 1 result was faster in one run and slower in the other. There is insufficient evidence to report one numeric optimization percentage.

The reported `total_partition_count = 1` for `FACT_SALES` is the decisive caveat: clustering or a one-partition table cannot be shown to have improved partition pruning. A table with one reported partition does not demonstrate that the clustering key is beneficial.

## Unsupported claims removed

The repository must not claim that:

- The clustering key proved a performance gain.
- `FACT_SALES` has demonstrated partition pruning across multiple partitions.
- A 19% overall improvement was verified.
- A 2.1-second baseline became 1.7 seconds as a reproducible benchmark.
- A reported index removed full-table scans.

The report's 2.1-second/1.7-second/19% values conflict with the Run 2-Run 3 timing evidence and are not used as benchmark values.

## Snowflake platform caveat

The resubmission described an index on `FACT_SALES(CUSTOMER_SK, DATE_KEY)`. Standard Snowflake SQL does not use this conventional `CREATE INDEX` syntax. It is represented in this repository only as a design experiment description and replaced with an optional Snowflake clustering-key statement.

Clustering should remain optional until a larger table and repeated multi-partition query evidence support it. The first tuning step should be to validate warehouse selection, query shape, result-caching state, partition metadata, and query profiles.

## Deployment and maintenance plan

- Separate development and production environments.
- Use `ETL_WH` for transformation and load activity.
- Use `ANALYTICS_WH` for analyst and dashboard queries.
- Schedule ETL tasks and monitor task failures.
- Monitor row reconciliation, warehouse usage, and query duration.
- Use 7-day Time Travel in production and 1 day in development.
- Retain fact records for three years.
- Project fact-table growth to approximately 569,514 rows by 2029.
- Revisit clustering, warehouse sizing, and query patterns using current measurements rather than this one benchmark.
