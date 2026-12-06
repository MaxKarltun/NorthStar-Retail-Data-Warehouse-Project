# Phase 7 - Model and Validation Findings

The Lab 7 submission builds a Power BI analytical model over exported Snowflake NorthStar data. The values below are reported submission evidence, not independently rerun results in this repository.

## Semantic model

`FACT_SALES` is the primary sales fact. It is modeled at one row per sales order line and contains the key fields and measures needed for revenue, units, and margin.

`FACT_RETURNS` is built from source returns joined to order-line information. The submission uses returned quantity and order-line keys so returns can be associated with the original sale and filtered by the original sales date.

The model connects both facts to these shared dimensions:

- `DIM_DATE`
- `DIM_CUSTOMER`
- `DIM_PRODUCT`
- `DIM_STORE`
- `DIM_PROMOTION`

Relationships use matching dimension keys and single-direction filtering. `DIM_DATE` is marked as the date table for time-intelligence functions.

## Measure logic

The submitted year-over-year measure compares current revenue with revenue shifted back one year using `DIM_DATE[FULL_DATE]`. It returns a blank result unless there is one selected year and both current and previous-year revenue are available.

Return rate is calculated as:

```text
Returned Units / Total Units
```

where returned units come from `FACT_RETURNS` and sold units come from `FACT_SALES`. Returns are grouped under the original sales date so a return does not shift the result into the later return month or year.

## Snowflake reconciliation

| Check | Reported result |
| --- | ---: |
| Revenue | $67,010,688.58 |
| Units sold | 185,926 |
| Units returned | 9,963 |
| Margin | 48.46% |
| Return rate | 9963 / 185926 = 5.36% |
| 2023 revenue | $31,502,707.23 |
| 2024 revenue | $35,507,981.35 |
| 2024 growth | 12.71% |

The Power BI revenue card, regional return-rate total, and annual growth report reconcile to the submitted Snowflake totals.

## Regional findings

The submitted regional table reports:

| Region | Return rate | Margin | Revenue |
| --- | ---: | ---: | ---: |
| Midwest | 5.32% | 48.72% | $11,227,001.95 |
| Northeast | 5.48% | 48.10% | $11,004,462.49 |
| Online | 5.82% | 52.11% | $13,303,313.12 |
| Southeast | 5.21% | 46.67% | $11,535,875.54 |
| West | 5.05% | 49.34% | $13,910,513.98 |
| Total | 5.36% | 48.46% | $67,010,688.58 |

Online is the largest revenue category in the submitted regional view and has the highest reported return rate. The West is the largest physical region and reports the lowest return rate.

## Starter visual findings

The submitted model includes:

- a 67.01M revenue card;
- regional revenue with Online shown separately;
- a five-dimension star-style relationship view;
- a regional matrix for revenue, margin percentage, and return rate;
- annual revenue and year-over-year growth;
- a bar comparison of 185,926 total units versus 9,963 returned units.

The annual growth measure returned 12.71% for 2024. The 2023 baseline is $31,502,707.23 and the 2024 result is $35,507,981.35.

## Refresh and reproducibility limitations

The submitted data is a snapshot. Refresh requires access to the original Snowflake exports and depends on their schema and file locations. The return fact must be re-exported to include new returns and the sales fact must be re-exported to include new sales.

The repository cannot independently validate the `.pbix` relationships or DAX without the report and data exports. Store the report and source screenshots in this phase directory before using these findings as a reproducible submission artifact.
