# Phase 8 - Executive Dashboard and Capstone

Phase 8 completes the NorthStar Retail data-warehousing lifecycle with an executive Power BI dashboard built on the validated Snowflake star schema and the governed analytical model from Lab 7.

**Video presentation:** [NorthStar Retail Executive BI Dashboard](https://youtu.be/CPz-DruUZFM)

## Final executive dashboard

![NorthStar Retail final executive dashboard](figures/northstar-executive-dashboard.svg)

**Figure 1.** Final executive dashboard with KPI cards, promotional margin analysis, monthly revenue trend, customer-segment revenue, return-rate hotspots, and interactive slicers.

## Executive outcome

The dashboard provides one governed source of truth for the executive questions established in the project requirements:

1. **What is driving sales performance?** Revenue grew 12.71% year over year, from $31.50M in 2023 to $35.51M in 2024.
2. **Which promotions create or destroy margin?** The two Doorbuster promotions generated negative net margins.
3. **Which customer segments create the most value?** Regular and Premium customers generate the majority of revenue.
4. **Where are return-rate hotspots?** Apparel is above 10%, and Electronics is approximately 8%, compared with the 5.36% company-wide return rate.

The most important finding is that the Doorbuster Electronics Blowout and Cyber Week Doorbuster promotions look healthy in revenue-only reporting but lose money once promotional discounts and product cost are included. Leadership should discontinue or redesign these promotions and reallocate resources toward profitable initiatives such as loyalty-based campaigns.

## Reconciled KPI summary

| Executive metric | Validated result |
| --- | ---: |
| Total revenue | $67,010,688.58 |
| Units sold | 185,926 |
| Units returned | 9,963 |
| Margin | 48.46% |
| 2024 year-over-year growth | 12.71% |
| Return rate | 5.36% |

These totals reconcile between Snowflake and the Power BI dashboard. The 2023 and 2024 revenues are $31,502,707.23 and $35,507,981.35, respectively.

## Dashboard design

The dashboard uses executive storytelling rather than a technical implementation view:

- Four KPI cards provide immediate financial context.
- A descending promotion chart exposes the only two negative-margin campaigns.
- A monthly trend highlights holiday-season peaks.
- A customer-segment chart identifies the strongest revenue groups.
- A category return-rate chart identifies quality and fulfillment priorities.
- Date, region, category, and sales-channel slicers filter every visual and KPI consistently.

The slicers support the same OLAP operations implemented in the warehouse: slicing by region or channel, dicing by product category and promotion, and drilling from year to month through `DIM_DATE`.

## Warehouse architecture

The NorthStar implementation follows a presentation-layer architecture:

1. Operational source data is staged and loaded into Snowflake.
2. `FACT_SALES` is joined to conformed Date, Customer, Product, Store, and Promotion dimensions.
3. Customer history is preserved with SCD Type 2.
4. ETL and warehouse validation reconcile fact rows and calculate sales, cost, margin, and return measures.
5. Imported Snowflake CSV snapshots feed the Power BI analytical model.

The warehouse carries product cost at line level, allowing margin to be calculated and sliced by promotion, product, region, and customer segment. DAX measures apply governed definitions consistently across every visual.

## Data quality and limitations

- Row counts and key relationships are reconciled through Snowflake warehouse checks.
- Power BI totals are validated against Snowflake totals.
- The report uses imported CSV snapshots rather than a live Snowflake connection, so refresh requires re-exporting data.
- Return rate uses units and is attributed to the original sales date, not the return date.
- Promotional margin includes product cost and promotional discount but excludes marketing spend.
- External acquisition, repeat-purchase, and customer-lifetime-value data are not included in the current promotion recommendation.

These limitations are documented because transparent assumptions increase confidence in executive recommendations.

## Executive recommendations

- Discontinue or redesign the Doorbuster Electronics Blowout and Cyber Week Doorbuster promotions.
- Reallocate marketing resources toward positive-margin campaigns and loyalty programs.
- Prioritize Apparel and Electronics for return-reduction work covering quality, sizing, fulfillment, and returns-root-cause analysis.
- Preserve the dashboard as a governed decision-support platform and refresh the CSV snapshots on a documented schedule.
- Add marketing spend and customer lifetime value to future campaign-profitability analysis.

## Deliverables

| Deliverable | Description |
| --- | --- |
| [Executive dashboard image](figures/northstar-executive-dashboard.svg) | Final Power BI dashboard evidence |
| [Video presentation](https://youtu.be/CPz-DruUZFM) | NorthStar dashboard walkthrough |
| [Lab 7 analytical model](../phase07-analytical-model/README.md) | Reconciled measures and relationships |
| [Lab 4 warehouse implementation](../phase04-star-schema-etl/README.md) | Star schema, ETL, SCD2, and quality checks |
| [Lab 5 analytical SQL](../phase05-olap-analytical-sql/README.md) | OLAP and analytical portfolio |

## Reference

Kimball, R., & Ross, M. (2013). *The Data Warehouse Toolkit: The Definitive Guide to Dimensional Modeling* (3rd ed.). Wiley.
