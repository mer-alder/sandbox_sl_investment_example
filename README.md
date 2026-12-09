# Investment Analytics | dbt Semantic Layer Sandbox

A fictional investment management company, modeled in dbt and Snowflake, for hands-on exploration of the dbt Semantic Layer in Google Sheets. The project demonstrates how a governed dimensional model and centralized metric definitions enable reporting analysts to explore financial data without writing SQL or manually joining tables.

## What this project demonstrates

- A complete seed-to-semantic-layer workflow using reproducible synthetic data.
- Staging, intermediate and dimensional mart modeling patterns.
- Conformed dimensions and automatic semantic joins across business processes.
- Simple, ratio, derived and cumulative metrics, including rolling windows.
- Period-end balances versus additive transaction amounts.
- Consistent metric definitions across reports and reporting tools.

## Project at a glance

| Component | Scope |
|---|---|
| Source data | 13 CSV seeds, 710,423 records |
| Coverage | January 2024 through December 2026 |
| SQL models | 32: 13 staging, 5 intermediate, 6 dimensions, 7 facts, 1 time spine |
| Semantic Layer | 13 semantic models and 31 metrics |
| Platform | dbt Cloud, Snowflake, traditional MetricFlow YAML |
| Reporting | Google Sheets dbt Semantic Layer add-on |
| Dependencies | No external dbt packages |

All clients, securities, benchmarks and financial activity are fictional. Values are in USD. Future-dated records are simulated, not forecasts.

## Repository structure

```text
investment_analytics/
├── dbt_project.yml
├── .gitignore
├── README.md
├── seeds/                         # CSV data and _seeds.yml
├── scripts/
│   └── generate_seed_data.py
├── tests/                         # Grain and reconciliation tests
└── models/
    ├── staging/                   # Views
    ├── intermediate/              # Business logic tables
    └── marts/
        ├── dimensions/            # Conformed dimensions
        ├── facts/                 # Financial activity and balances
        ├── metricflow_time_spine.sql
        ├── _models.yml            # Time spine configuration
        └── semantic/
            ├── _semantic_models.yml
            └── _metrics.yml
```

## Source data

The Python generator simulates related investment activity rather than independently randomizing financial facts. Purchases, sales, prices, external cash flows and fees feed portfolio balances. Holdings are captured at month-end; prices and valuations are captured on weekdays.

| Seed | Rows | Grain |
|---|---:|---|
| raw_accounts | 400 | account_id |
| raw_advisors | 20 | advisor_id |
| raw_benchmark_returns | 3,920 | benchmark_id, return_date |
| raw_benchmarks | 5 | benchmark_id |
| raw_cash_flows | 10,071 | cash_flow_id |
| raw_clients | 250 | client_id |
| raw_management_fees | 18,000 | fee_id |
| raw_portfolio_positions | 180,000 | portfolio_id, security_id, valuation_date |
| raw_portfolio_valuations | 392,000 | portfolio_id, valuation_date |
| raw_portfolios | 500 | portfolio_id |
| raw_securities | 100 | security_id |
| raw_security_prices | 78,400 | security_id, price_date |
| raw_trades | 26,757 | trade_id |

## Data architecture

```mermaid
flowchart TD
    S[13 CSV seeds] --> ST[13 staging views]
    ST --> I[5 intermediate tables]
    ST --> D[6 conformed dimensions]
    ST --> F[7 fact tables]
    I --> F
    D --> SL[Semantic models and metrics]
    F --> SL
    T[Daily MetricFlow time spine] --> SL
    SL --> G[Google Sheets]
```

### Staging

Each `raw_*` seed has a corresponding `stg_*` view. This layer standardizes types and provides a consistent interface to the source data. Seeds are referenced with `ref()` rather than `source()` because dbt manages their loading.

### Intermediate

| Model | Responsibility |
|---|---|
| `int_portfolio_context` | Resolves portfolio, account, client, advisor and benchmark keys. |
| `int_trades_enriched` | Separates gross buy and sell amounts. |
| `int_cash_flows_classified` | Separates deposits and withdrawals and calculates signed net flows. |
| `int_positions_valued` | Joins holdings to closing prices and calculates market value and unrealized gain. |
| `int_portfolio_daily_returns` | Adds benchmark daily returns, net investment gain and an estimated daily return. |

### Dimensions

| Model | Grain | Reporting attributes |
|---|---|---|
| `dim_clients` | Client | Name, type, region, wealth segment, risk tolerance, status |
| `dim_advisors` | Advisor | Name, region, team |
| `dim_accounts` | Account | Type, tax status, status |
| `dim_portfolios` | Portfolio | Name, strategy, currency |
| `dim_securities` | Security | Ticker, name, asset class, sector, geography |
| `dim_benchmarks` | Benchmark | Name, category |

### Facts

| Model | Grain | Business process |
|---|---|---|
| `fct_trades` | Trade | Executions, volume and commissions |
| `fct_cash_flows` | Cash transaction | Deposits and withdrawals |
| `fct_portfolio_daily` | Portfolio / weekday | AUM, cash, securities value and investment gain |
| `fct_positions` | Portfolio / security / month-end | Holdings, cost basis and unrealized gain |
| `fct_management_fees` | Portfolio / fee period | Management fee revenue |
| `fct_security_prices` | Security / weekday | Closing prices |
| `fct_benchmark_daily` | Benchmark / weekday | Daily benchmark returns |

### Relationships and semantic joins

```mermaid
erDiagram
    ADVISOR ||--o{ CLIENT : advises
    CLIENT ||--o{ ACCOUNT : owns
    ACCOUNT ||--o{ PORTFOLIO : contains
    BENCHMARK ||--o{ PORTFOLIO : benchmarks
    PORTFOLIO ||--o{ TRADE : executes
    PORTFOLIO ||--o{ CASH_FLOW : receives
    PORTFOLIO ||--o{ DAILY_VALUATION : has
    PORTFOLIO ||--o{ POSITION : holds
    PORTFOLIO ||--o{ MANAGEMENT_FEE : incurs
    SECURITY ||--o{ TRADE : traded
    SECURITY ||--o{ POSITION : held
    SECURITY ||--o{ SECURITY_PRICE : priced
    BENCHMARK ||--o{ BENCHMARK_RETURN : tracks
```

This diagram describes business relationships. The physical fact tables also carry direct conformed foreign keys where applicable. MetricFlow uses primary entities on dimensions and foreign entities on facts to resolve joins. Multi-fact queries should use dimensions shared by all selected metrics, rather than directly joining facts at different grains. Security-level dimensions are not available for portfolio-level AUM or management fees.

## Semantic Layer

The semantic model YAML maps mart tables to entities, dimensions and measures. The metric YAML defines reusable business calculations with labels and descriptions. Analysts select metrics and dimensions; MetricFlow generates the required SQL.

The `metricflow_time_spine` table contains 1,096 consecutive calendar dates, including weekends, from 2024-01-01 through 2026-12-31. It supports time grouping and cumulative calculations; it does not create actual weekend portfolio valuations.

### Metric catalog

| Metric | Definition | Type |
|---|---|---|
| `total_trades` | Number of executed trades. | simple |
| `total_trade_volume` | Gross USD traded, buys plus sells. | simple |
| `buy_volume` | Gross USD purchases. | simple |
| `sell_volume` | Gross USD sales. | simple |
| `total_commissions` | USD transaction commissions charged to portfolios. | simple |
| `average_trade_size` | Gross USD volume divided by executed trade count. | ratio |
| `total_deposits` | External cash deposited in USD, including initial funding. | simple |
| `total_withdrawals` | External cash withdrawn in USD, expressed positively. | simple |
| `net_cash_flow` | Deposits less withdrawals in USD. | simple |
| `rolling_30_day_net_cash_flow` | Signed external cash flows accumulated over rolling 30 day. | cumulative |
| `year_to_date_net_cash_flow` | Signed external cash flows accumulated over year to date. | cumulative |
| `cumulative_net_cash_flow` | Signed external cash flows accumulated over cumulative. | cumulative |
| `total_aum` | USD cash plus securities at the last observed trading date in each requested period. | simple |
| `cash_balance` | USD cash at period end. | simple |
| `securities_market_value` | USD securities value at period end, excluding cash. | simple |
| `active_clients` | Distinct funded clients at period end; all synthetic clients are active. | simple |
| `active_accounts` | Distinct funded accounts at period end. | simple |
| `active_portfolios` | Distinct funded portfolios at period end. | simple |
| `net_investment_gain` | USD change in portfolio value excluding external flows, net of fees and commissions. | simple |
| `average_aum_per_client` | Period-end AUM divided by distinct funded clients. | ratio |
| `holdings_market_value` | USD securities value at latest available monthly holdings snapshot. | simple |
| `holdings_cost_basis` | Remaining acquisition cost including buy commissions at month-end. | simple |
| `unrealized_gain` | Market value less remaining cost basis at month-end. | simple |
| `securities_held` | Distinct securities held at latest monthly snapshot. | simple |
| `unrealized_return` | Unrealized gain divided by remaining cost basis; decimal fraction, not time-weighted return. | ratio |
| `management_fee_revenue` | USD management fees charged during the period. | simple |
| `total_fee_and_commission_revenue` | Management fees plus trading commissions; assumes commissions are retained by the firm. | derived |
| `year_to_date_management_fees` | Management fees accumulated since January 1. | cumulative |
| `period_fee_to_ending_aum` | Period management fees divided by ending AUM; not annualized or an effective contractual fee rate. | ratio |
| `benchmark_observations` | Number of benchmark daily observations. | simple |
| `average_security_close` | Arithmetic mean of observed closing prices in USD; not a portfolio valuation. | simple |

## Financial conventions and limitations

- AUM includes cash and securities. Holdings market value excludes cash. Compare holdings with securities market value at matching month-end dates.
- AUM, cash, holdings and funded population counts are non-additive across time. The semantic definitions use the latest observed date in the requested period. Do not sum monthly ending balances to calculate annual AUM.
- Trades and cash flow amounts are positive in the source. Direction is determined by transaction type; net cash flow is deposits minus withdrawals. Initial funding is included in deposits.
- Cost basis includes buy commissions and uses average-cost relief on sales. Fees are charged monthly using pre-fee closing value and the annual fee rate divided by 12, capped by available cash.
- Net investment gain is the change in value less external flows, net of fees and commissions. The intermediate estimated daily return uses prior value plus net external flow as its denominator (a simplified beginning-of-day flow assumption). It is not a production-grade time-weighted return. No compounded portfolio performance metric is exposed.
- Unrealized return is gain divided by remaining cost basis, not total investment performance. Period fee to ending AUM is not annualized. Format ratios as percentages in Sheets.
- All portfolios start on the first date; clients and accounts are active. Weekdays include market holidays. No dividends, interest, leverage, short sales, taxes, FX or corporate actions are modeled. Strategy determines initial allocation, not ongoing rebalancing.

## Getting started

### Prerequisites

A dbt project connected to Snowflake, a development environment with permissions to create seed tables, views and tables, and a dbt engine supporting the supplied traditional MetricFlow syntax and explicit time spine configuration. For the POC, you also need an eligible dbt Semantic Layer deployment environment and access to the Google Sheets integration.

### Build and test

Copy the supplied seeds, models, tests and scripts into the project root, alongside `dbt_project.yml`. In dbt Cloud Studio, run:

```bash
dbt parse
dbt build
```

For an incremental troubleshooting workflow:

```bash
dbt seed --full-refresh
dbt build --select path:models/staging
dbt build --select path:models/intermediate
dbt build --select path:models/marts
dbt test
```

The project uses the environment's target schema; no custom schemas are configured. For local dbt Core execution, configure a matching `investment_analytics` profile and Snowflake credentials separately. Never commit credentials.

### Data quality

Seed YAML defines explicit types and key/relationship tests. Mart YAML adds model documentation and key tests. Singular tests check composite grains for prices, positions, valuations and benchmark returns, plus valuation arithmetic and month-end holdings reconciliation. A successful build is necessary but does not prove that every semantic query is valid.

### Regenerate synthetic data (optional)

```bash
python scripts/generate_seed_data.py
dbt seed --full-refresh
dbt build
```

The generator uses Python's standard library and a fixed random seed. It overwrites the CSVs in `seeds/`; preserve any customized data before running it.

## Deploying the Semantic Layer

1. Commit the project to Git and merge it into the deployment branch.
2. Run a production deployment job with `dbt build` and confirm success.
3. Configure the Semantic Layer for the intended deployment environment in dbt Cloud, using credentials with read access to the mart relations and time spine.
4. Grant authorized POC analysts access to the Semantic Layer and configure the Google Sheets integration against that environment.
5. Validate metric discovery, individual metric queries, shared-dimension multi-metric queries and period-end/cumulative behavior before distributing the workbook.

Exact configuration screens and authentication options depend on the dbt account and integration version. Do not store service tokens in this repository or shared worksheets.

## Google Sheets analyst exercises

Use the dbt Semantic Layer add-on to connect to the deployment environment. Select metrics, dimensions, time grain and filters using its query interface, then run the query into a sheet. The following exercises progress from single-fact analysis to cross-fact reporting.

| Exercise | Metrics | Dimensions / grain |
|---|---|---|
| Monthly AUM trend | `total_aum` | Month |
| Advisor performance | `total_aum`, `active_clients` | Advisor name, month |
| Asset allocation | `holdings_market_value` | Security asset class, month |
| Trading activity | `total_trade_volume`, `average_trade_size` | Security sector, quarter |
| Client revenue | `management_fee_revenue`, `total_commissions` | Client wealth segment, month |
| Cash flow trend | `net_cash_flow`, `rolling_30_day_net_cash_flow` | Day |
| Strategy comparison | `total_aum`, `management_fee_revenue`, `period_fee_to_ending_aum` | Portfolio investment strategy, quarter |

Suggested workbook tabs: Executive Overview, Advisor Performance, Asset Allocation, Trading & Cash Flows, Revenue Analysis. Add charts and filters after retrieving the governed metrics. Try changing dimensions without rewriting SQL. Use the dimension picker; displayed names may differ from entity-qualified names such as `advisor__advisor_name`.

### POC acceptance criteria

- All expected metrics are discoverable with understandable descriptions.
- AUM matches the final observed valuation date for a selected month, not the sum of daily balances.
- Holdings reconcile to securities market value at matching month-end dates within the configured test tolerance.
- Net cash flow equals deposits less withdrawals.
- Multi-fact queries by common dimensions execute without duplicated amounts.
- Rolling and year-to-date metrics behave correctly across period boundaries.
- Repeated queries with the same metrics, filters and grain return consistent results.

## Version control

Keep source CSVs, SQL, YAML, tests, scripts and documentation in Git. Exclude generated artifacts and local credentials:

```gitignore
target/
logs/
dbt_packages/
dbt_internal_packages/
.venv/
.env
.user.yml
.DS_Store
```

If generated files are already tracked, remove them from the Git index with `git rm -r --cached --ignore-unmatch target/ logs/` and commit the change. This does not delete local copies.

## Validation status and next steps

The project owner has reported a successful dbt build. Semantic Layer deployment and Google Sheets query validation have not yet been confirmed. Potential extensions include compounded investment performance, benchmark-relative returns, historical client/advisor attributes, daily holdings and additional investment accounting events. This sandbox is intended for education and proof-of-concept reporting, not investment decisions or production accounting.
