# Telco Customer Churn Analysis

Which customers leave a telecom company, and how much money does it cost? I answered this with Python (pandas), SQL Server and Power BI.

The data is the IBM Telco Customer Churn sample from Kaggle: 7,043 customers, 21 columns, one row per customer.

![Dashboard](images/telco_dashboard.png)

## What I found

- **26.5% of customers left** (1,869 of 7,043). They paid $139K of the $456K monthly revenue, which is **30.5%**. Customers who leave pay more than average (about $74 a month against about $65).
- **Contract is the biggest signal.** Month-to-month customers churn at 42.7%, one-year at 11.3%, two-year at 2.8%. Month-to-month customers are 55% of all customers and about 88% of the ones who left.
- **New customers leave most.** Churn is 47.4% in the first 12 months and 9.5% after 49 months.
- **Fiber optic customers churn at 41.9%**, DSL at 19.0%, customers with no internet at 7.4%.
- **Electronic check users churn at 45.3%.** The other three payment methods are between 15.2% and 19.1%.
- **No tech support: 41.6%.** With tech support: 15.2%.
- **Monthly charge:** churn rises from 9.8% (under $30) to about 34% (above $60), then stays flat.

## How I did it

1. **Python (pandas).** Loaded the file and checked shape, column types, missing values and duplicates (none). `TotalCharges` was stored as text because 11 values were blank. All 11 are new customers with tenure 0 who have not left, so they have not been billed yet. I filled them with 0 and saved a clean CSV. I also recalculated the main churn numbers in pandas and they match the SQL results.
2. **SQL Server.** Imported the clean CSV, built a typed `customers` table with `TRY_CAST`, and wrote queries for churn rate by contract, tenure band, internet service, payment method, tech support and monthly charge band. Bands use `CASE` with a sort column. One more query calculates the revenue lost to churn. Seven views feed the dashboard.
3. **Power BI.** Connected to the views and built one page: three cards and four charts. Red bars are above the 26.5% company average.

## Limits

- The data shows which groups leave, not why. A longer contract or tech support may not be what keeps people.
- The groups overlap. A customer can be new, on a month-to-month plan and paying by electronic check at the same time, so the findings partly count the same people.
- `tenure` is the months a customer has been with the company. For customers who stayed, it is still growing.
- The lowest monthly charge band probably includes many customers with no internet, so I did not read it as a price effect.
- It is a sample dataset. There is no column for the reason someone left.

## Files

| Folder | What is in it |
|---|---|
| `data/` | Original CSV and the cleaned CSV |
| `notebook/` | Python notebook: cleaning and checks in pandas |
| `sql/` | Table script and the churn queries |
| `sql/views/` | `CREATE VIEW` scripts used by Power BI |
| `powerbi/` | Power BI dashboard file |
| `images/` | Dashboard screenshot |
