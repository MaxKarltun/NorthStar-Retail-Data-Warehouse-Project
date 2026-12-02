# Phase 6 - Physical Design and Optimization

Phase 6 documents the Lab 6 physical-design and optimization resubmission for the implemented NorthStar sales star schema. The focus is a repeatable Snowflake benchmark, clustering/partition behavior, deployment planning, and a maintenance plan.

## Deliverables

| Document | Contents |
| --- | --- |
| [Physical-design SQL](physical-design.sql) | Query benchmarks, partition checks, clustering options, and maintenance SQL |
| [Optimization findings](findings.md) | Evidence-backed timing comparison and verified limitations |

## Scope and evidence boundary

The repository does not contain the original Lab 6 Snowflake account, workload logs, or execution history. The findings below are based on the reported Lab 6 resubmission evidence and have not been independently rerun here. `Run 1` was excluded because the Lab 6 comparison identified it as a cache or cold-run outlier. Runs 2 and 3 are the comparison runs, with result caching disabled.

The Lab 6 report describes RFM and category-performance analytical queries. Snowflake standard `CREATE INDEX` syntax is not assumed to be valid for this platform. The repository instead distinguishes:

- Snowflake clustering with `CLUSTER BY`
- Snowflake automatic result caching
- Query pattern and pruning behavior
- Warehouse sizing and scaling

An index is therefore not presented as a verified optimization in this repository.

## Benchmark method

The timing evidence is for warm runs with result caching disabled:

| Query | Run 2, before | Run 3, before | Run 2, after | Run 3, after |
| --- | ---: | ---: | ---: | ---: |
| RFM / Query 1 | 665 ms | 177 ms | 319 ms | 521 ms |
| Category Performance / Query 2 | 896 ms | 121 ms | 132 ms | 184 ms |

The benchmark also reported `FACT_SALES.total_partition_count = 1`. This means the tested table had only one reported partition, so clustering and partition skipping could not be established as beneficial. The timing changes are mixed and should not be converted into a claimed percentage speed-up.

## Query 1 — After Clustering: Query Profile, Run 3

![Snowflake Query 1 query profile after clustering, run 3](figures/query-1-after-clustering-run-3.png)

The reported run 3 profile shows the query's scans, joins, aggregations, and window functions. It does not by itself establish an improvement from clustering.

## Physical design

The reported fact table is `FACT_SALES`. The proposed clustering expressions for the two benchmark patterns are:

```sql
ALTER TABLE FACT_SALES
  CLUSTER BY (CUSTOMER_SK, DATE_KEY);
```

This definition is retained as an optimization experiment, not a required or proven production change. Before applying it, confirm Snowflake edition and account features, table size, query patterns, and clustering cost. Snowflake clustering is not suitable for every small or low-volume table.

The earlier report's `CREATE INDEX (CUSTOMER_SK, DATE_KEY)` claim is not reproduced as implemented SQL because it is not consistent with standard Snowflake support. The workload should instead be tuned by clustering, warehouse sizing, query design, and selective pruning only when partition and query-profile evidence support it.

## Deployment

- Maintain separate development and production environments.
- Use `ETL_WH` for loading and transformation work.
- Use `ANALYTICS_WH` for reporting and analytical queries.
- Schedule ETL through the warehouse task or scheduler.
- Monitor failed loads, row-count reconciliation, warehouse usage, query duration, and clustering metadata.
- Retain fact data for three years.
- Set Time Travel to 7 days in production and 1 day in development.

## Maintenance and growth

- Review load-task success, source-to-fact reconciliation, duplicate facts, and null foreign keys after each load.
- Run warehouse usage and query-history reviews periodically.
- Re-run clustering and partition checks before changing clustering keys.
- Review clustering keys as query patterns or table size change.
- Revisit warehouse size and auto-suspend settings from measured concurrency and latency.
- Refresh a fact-table growth review annually.

The Lab 6 deployment plan projects approximately 569,514 fact rows by 2029. This is a planning estimate, not a measured 2029 fact-table result.
