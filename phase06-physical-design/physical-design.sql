-- Phase 6 - Snowflake physical design and maintenance checks
-- Adapt database and schema qualifiers to the target account.

USE DATABASE MMIS642;
USE SCHEMA PUBLIC;
ALTER SESSION SET USE_CACHED_RESULT = FALSE;

-- RFM benchmark query
-- Historical customer, recency, frequency, and monetary-value shape.
SELECT
    CUSTOMER_SK,
    MAX(DATE_KEY) AS LAST_PURCHASE_DATE_KEY,
    COUNT(DISTINCT ORDER_ID) AS PURCHASE_FREQUENCY,
    SUM(EXTENDED_SALES) AS MONETARY_VALUE
FROM FACT_SALES
GROUP BY CUSTOMER_SK
ORDER BY MONETARY_VALUE DESC;

-- Category performance benchmark query
SELECT
    P.CATEGORY,
    SUM(F.UNITS) AS UNITS_SOLD,
    SUM(F.EXTENDED_SALES) AS REVENUE,
    SUM(F.MARGIN) AS MARGIN
FROM FACT_SALES AS F
JOIN DIM_PRODUCT AS P
  ON F.PRODUCT_SK = P.PRODUCT_SK
GROUP BY P.CATEGORY
ORDER BY REVENUE DESC;

-- Snowflake clustering experiment: optional, not an assumed requirement.
-- Capture warehouse usage and query history before and after this change.
ALTER TABLE FACT_SALES
  CLUSTER BY (CUSTOMER_SK, DATE_KEY);

-- Verify the clustering definition after applying the experiment.
SHOW CLUSTERING KEYS IN TABLE FACT_SALES;

-- Inspect clustering metadata after the clustering key is applied.
SELECT SYSTEM$CLUSTERING_INFORMATION(
    'MMIS642.PUBLIC.FACT_SALES',
    '(CUSTOMER_SK, DATE_KEY)'
);

-- Environment and retention design (apply with account-appropriate values).
CREATE WAREHOUSE IF NOT EXISTS ETL_WH
  AUTO_SUSPEND = 60
  AUTO_RESUME = TRUE;

CREATE WAREHOUSE IF NOT EXISTS ANALYTICS_WH
  AUTO_SUSPEND = 60
  AUTO_RESUME = TRUE;

-- Example production retentions; adjust through warehouse or table DDL.
-- ALTER DATABASE MMIS642 SET DATA_RETENTION_TIME_IN_DAYS = 7;
-- ALTER SCHEMA PUBLIC SET DATA_RETENTION_TIME_IN_DAYS = 7;
-- Development environments can use 1 day.
