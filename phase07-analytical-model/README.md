# Phase 7 - Analytical Model and Starter Visuals

Phase 7 documents the Lab 7 Power BI analytical model for NorthStar Retail. It connects Snowflake sales and returns data to shared dimensions and provides starter visuals for annual performance, regional results, and returned units.

## Deliverables

| Document | Contents |
| --- | --- |
| [Power BI DAX measures](measures.dax) | Revenue, units, margin, year-over-year growth, and return-rate measures |
| [Model design and validation findings](findings.md) | Relationship design, visuals, reconciliations, and refresh limitations |
| [Validation SQL](validation.sql) | Snowflake checks for revenue, units, margin, returns, and growth |

## Figure 1 - Shared analytical model

![NorthStar Power BI star-schema model](figures/model-design.svg)

**Figure 1.** Sales and returns share the Date, Customer, Product, Store, and Promotion dimensions.

## Figure 2 - Total revenue and units

![Total revenue and units cards](figures/total-revenue-units.svg)

**Figure 2.** Reported Power BI totals for revenue and units sold.

## Figure 3 - Regional performance

![Regional revenue and margin performance](figures/regional-performance.svg)

**Figure 3.** Revenue, margin percentage, and return rate by store region.

## Figure 4 - Annual revenue and growth

![Annual revenue and year-over-year growth](figures/annual-growth.svg)

**Figure 4.** 2024 revenue grew 12.71% from 2023.

## Figure 5 - Units sold and returned

![Units sold and returned comparison](figures/units-sold-returned.svg)

**Figure 5.** The submitted report compares 185,926 units sold with 9,963 units returned.

## Model scope

The model uses imported CSV exports from Snowflake as a data snapshot:

- `FACT_SALES` contains one row per sales order line.
- `FACT_RETURNS` is built from source returns and order-line keys.
- `DIM_DATE`, `DIM_CUSTOMER`, `DIM_PRODUCT`, `DIM_STORE`, and `DIM_PROMOTION` are shared dimensions.
- Relationships use matching keys and single-direction filtering from dimensions to facts.
- `DIM_DATE` is marked as the date table.
- Returns are associated with the original sales date, not the return date.

The model supports the starter reporting patterns shown in Lab 7: a revenue card, regional revenue, the star-schema relationship view, regional margin and return rate, annual revenue and year-over-year growth, and units sold versus returned units.

## Validation summary

| Measure | Snowflake / Power BI result |
| --- | ---: |
| Revenue | $67,010,688.58 |
| Units sold | 185,926 |
| Units returned | 9,963 |
| Margin | 48.46% |
| Return rate | 5.36% |
| 2023 revenue | $31,502,707.23 |
| 2024 revenue | $35,507,981.35 |
| 2024 year-over-year growth | 12.71% |

The report matches the submitted $67.01M revenue card and reconciles the regional return-rate total to 5.36%.

## Starter visual patterns

- Total revenue card based on `FACT_SALES`.
- Revenue by store region, including the Online store category.
- Relationship model showing sales and returns connected to the five dimensions.
- Revenue, margin percentage, and return rate by region.
- Annual revenue with year-over-year growth.
- A unit comparison of sold and returned units.

## Refresh and evidence boundary

The repository does not contain the original `.pbix` file, imported CSV exports, or a live Snowflake connection. The model refresh is therefore limited to re-importing the exported files. `FACT_RETURNS` must be re-exported to include new return records.

The values and visual descriptions in this phase come from the Lab 7 submission and have not been independently rerun here. Add the Power BI report file and source screenshots to this directory for a fully reproducible evidence package.

## References

- Kimball, R., & Ross (2013). *The Data Warehouse Toolkit: The Definitive Guide to Dimensional Modeling* (3rd ed.). Wiley.
