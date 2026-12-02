# Brazilian E-Commerce Business Analytics

![Python](https://img.shields.io/badge/Python-3.x-3776AB?logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-Data%20Analysis-150458?logo=pandas&logoColor=white)
![MySQL](https://img.shields.io/badge/SQL-MySQL%208.0%2B-4479A1?logo=mysql&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-F37626?logo=jupyter&logoColor=white)
![Chart.js](https://img.shields.io/badge/Dashboard-Chart.js-FF6384?logo=chartdotjs&logoColor=white)

An end-to-end analytics project on the **Olist Brazilian E-Commerce Public Dataset**: nine relational tables, roughly 100,000 orders placed between September 2016 and October 2018. The project validates and joins the data, analyzes sales, products, customers, sellers, payments, delivery, and reviews in Python and SQL, and presents the results in an interactive HTML dashboard with business recommendations.

## 📊 Live Dashboard

> [!IMPORTANT]
> **To open the dashboard:** copy the link below and paste it into Chrome.

```
https://jlanalystdev.github.io/Brazillian-E-commerce-Dataset/Dashboard/olist_dashboard_full.html
```

Or click here: [**Open the Olist Dashboard**](https://jlanalystdev.github.io/Brazillian-E-commerce-Dataset/Dashboard/olist_dashboard_full.html)
---

## Table of Contents

1. [Headline Results](#headline-results)
2. [Business Questions](#business-questions)
3. [Key Findings](#key-findings)
4. [Business Recommendations](#business-recommendations)
5. [Visual Highlights](#visual-highlights)
6. [Interactive Dashboard](#interactive-dashboard)
7. [Data and Architecture](#data-and-architecture)
8. [Data Quality and Validation](#data-quality-and-validation)
9. [Methodology](#methodology)
10. [Tech Stack](#tech-stack)
11. [Repository Structure](#repository-structure)
12. [How to Reproduce](#how-to-reproduce)
13. [Limitations](#limitations)
14. [Dataset Attribution and License](#dataset-attribution-and-license)

---

## Headline Results

| Metric | Result |
|---|---|
| Revenue (delivered orders, excluding freight) | **R$ 13.22M** from **96,478** delivered orders |
| Average order value | **R$ 137.04** |
| Peak month | **November 2017** (R$ 987,765) |
| Jan-Aug 2018 vs Jan-Aug 2017 revenue | **+141.1%** |
| Top category by revenue | **health_beauty** (9.3% of revenue); top 10 categories hold **62.4%** |
| Top state | **São Paulo (SP)**: 38.3% of revenue; top 3 states hold **63.4%** |
| Seller concentration | Top 10% of sellers earn **67.1%** of revenue; **17.9%** of sellers produce 80% |
| Repeat customers | Only **3.0%** of customers, generating 5.5% of revenue |
| Most used payment method | **Credit card**: 73.9% of transactions, 78.3% of payment value |
| Median delivery time | **10.2 days** (90th percentile: 23.1 days) |
| On-time delivery rate | **93.2%** (late orders average 10.6 days late) |
| Average review score | **4.09 / 5** |
| Review score, on-time vs late orders | **4.29** vs **2.27** |

---

## Business Questions

The analysis is organized around 14 questions a commercial team would ask:

1. How is the business performing overall, and how has it changed over time?
2. Which product categories generate the most revenue?
3. Which product categories generate the highest sales volume?
4. Where are customers geographically concentrated?
5. Does customer concentration correspond with revenue concentration?
6. Which sellers are the strongest performers?
7. How concentrated is revenue among sellers?
8. How long does delivery typically take?
9. How reliable is delivery compared with the estimated delivery date?
10. Is delivery performance associated with customer satisfaction?
11. Which payment methods are most commonly used?
12. How do customers prefer to pay in terms of installments?
13. Which regions, categories, or customer segments represent growth opportunities?
14. What factors are associated with poor customer experiences?

---

## Key Findings

### Sales
- Revenue growth came mainly from **order volume**, not larger baskets.
- Revenue peaked in **November 2017**, and Jan-Aug 2018 revenue was **141.1% higher** than the same period in 2017.

### Products
- The top 10 categories generate **62.4%** of revenue across 74 categories.
- Eight categories appear in both the top 10 by revenue and by volume, including `health_beauty`, `bed_bath_table`, `sports_leisure`, and `computers_accessories`.
- `watches_gifts`, `cool_stuff`, and `toys` earn high revenue through higher prices (for example, `watches_gifts` averages about R$ 199 per item), while `garden_tools` and `telephony` sell in volume but earn less.

| Rank | Category | Revenue (R$) | Share |
|---:|---|---:|---:|
| 1 | health_beauty | 1,233,132 | 9.3% |
| 2 | watches_gifts | 1,166,177 | 8.8% |
| 3 | bed_bath_table | 1,023,435 | 7.7% |
| 4 | sports_leisure | 954,853 | 7.2% |
| 5 | computers_accessories | 888,725 | 6.7% |

### Customers and Geography
- **São Paulo** accounts for 41.9% of customers and 38.3% of revenue; **SP, RJ, and MG** together hold 63.4% of revenue.
- Customer concentration tracks revenue concentration closely across states.
- The business is **acquisition-heavy**: 90,557 of 93,358 customers with a delivered order purchased only once, and repeat customers are 3.0% of the base.
- A lightweight RFM-style segmentation shows that 38.9% of customers are "dormant one-time" buyers, while loyal repeat buyers are only 1.9%.

### Sellers
- The 3,095 sellers operate across 23 states, and 59.7% are based in SP.
- The median seller earns **R$ 846**, against a mean of R$ 4,452, which shows a heavily skewed distribution.
- Revenue concentration is both a partnership opportunity and a dependency risk.

### Payments
- Credit cards dominate (73.9% of transactions), followed by boleto (19.0%), vouchers (5.6%), and debit cards (1.5%).
- **66.9%** of credit-card payments are split into 2 or more installments (mean 3.5).
- The credit-card share rises with order value, from 71.7% in the lowest value band to 81.3% in the highest, while boleto falls from 23.7% to 16.6%.

### Delivery and Logistics
- Median delivery takes **10.2 days**, and the median promise buffer is 11.9 days, so most orders arrive well ahead of the estimate.
- Delivery varies widely by region: **SP is fastest (7.2 days median)** and **AM slowest (25.9 days)**.
- Late-delivery rates are highest in **AL (21.4%)**, **MA (17.4%)**, and **SE (15.2%)**.
- Same-state orders have a median of **6.6 days** against **12.7 days** for cross-state orders.
- `office_furniture` is the slowest category (19.0 days median).

### Customer Satisfaction
- 77.1% of reviews are positive (4-5 stars) and 14.7% are negative (1-2 stars).
- Late orders score **2.02 points lower** than on-time orders (2.27 vs 4.29), and scores fall as delays grow:

| Delivery vs estimate | Orders | Avg review |
|---|---:|---:|
| 7+ days early | 75,602 | 4.31 |
| 0-7 days early | 13,668 | 4.17 |
| 1-3 days late | 1,847 | 3.29 |
| 4-7 days late | 1,744 | 2.10 |
| 8-14 days late | 1,441 | 1.67 |
| 15+ days late | 1,333 | 1.73 |

- Late deliveries are 6.7% of orders but **32.5% of 1-2 star reviews**.
- The lowest-rated categories include `office_furniture` (3.51), `fixed_telephony` (3.75), and `fashion_male_clothing` (3.76).

> These are **associations, not proof of causation**. Late orders may also involve damaged items or poor communication that lower the score at the same time.

---

## Business Recommendations

| # | Recommendation | Supporting evidence |
|---:|---|---|
| 1 | **Prioritize high-performing categories** in promotions and inventory planning, separating value categories from volume categories. | Top 10 categories hold 62.4% of revenue |
| 2 | **Monitor delivery performance** by seller, state, and category, and act on consistent underperformers. | SP 7.2 days vs AM 25.9 days |
| 3 | **Treat late delivery as a customer-experience risk**: improve estimate accuracy and communicate delays proactively. | Late orders: 2.27 vs 4.29 average score |
| 4 | **Investigate low-rated categories** for product-quality or expectation gaps. | `office_furniture` is both slowest and lowest-rated |
| 5 | **Explore underserved regions** with a plan for local or nearby fulfilment. | Cross-state orders take about twice as long |
| 6 | **Protect and diversify the seller base**: build relationships with top sellers and recruit in under-supplied states. | 17.9% of sellers produce 80% of revenue |
| 7 | **Build retention programs** for new and lapsed repeat customers. | Only 3.0% of customers repeat |
| 8 | **Design promotions around installments** and credit cards, especially for higher-priced items. | 66.9% of card payments use installments |

---

## Visual Highlights

All 15 charts are in [`Visualizations/`](Visualizations/).

**Monthly revenue and orders**

![Monthly revenue and orders](Visualizations/02_monthly_revenue_orders_trend.png)

**Top 10 categories by revenue**

![Top 10 categories by revenue](Visualizations/04_top10_categories_by_revenue.png)

**Seller revenue concentration (Pareto)**

![Seller revenue Pareto](Visualizations/15_pareto_seller_revenue_concentration.png)

**Delivery time and delay distribution**

![Delivery time distribution](Visualizations/10_delivery_time_distribution_and_delay.png)

**Review scores: on-time vs late**

![Review score on-time vs late](Visualizations/13_review_score_ontime_vs_late.png)

---

## Interactive Dashboard

[`Dashboard/olist_dashboard_full.html`](Dashboard/olist_dashboard_full.html) is a self-contained, interactive executive dashboard built with HTML, JavaScript, and Chart.js. It has six pages:

- Executive Overview
- Sales Performance
- Customer Analytics
- Seller Analytics
- Logistics & Delivery
- Customer Satisfaction

Global filters cover month range, customer state, product category, order status, payment type, and seller.

**To open it:** download the file and open it in any modern browser. GitHub shows HTML files as source code, so it will not render inside the repository. An internet connection is needed to load Chart.js and the fonts from their CDNs.

---

## Data and Architecture

The dataset has multiple relational tables connected by shared keys. `orders` is the central transaction table.

```text
customers
    │  customer_id
    ▼
 orders ───────── order_id ──────► payments
    │
    ├──────────── order_id ──────► reviews
    │
    │  order_id
    ▼
order_items
    ├── product_id ──► products ── product_category_name ──► category_translation
    └── seller_id  ──► sellers
```

| Table | Rows | Purpose |
|---|---:|---|
| `orders` | 99,441 | Order status and lifecycle timestamps |
| `order_items` | 112,650 | Products, sellers, price, and freight per item |
| `payments` | 103,886 | Payment method, installments, and value |
| `reviews` | 99,026 | Review scores and comments |
| `customers` | 99,441 | Customer IDs and location |
| `products` | 32,951 | Category and physical attributes |
| `sellers` | 3,095 | Seller IDs and location |
| `category_translation` | 71 | Portuguese-to-English category names |

The order history runs from **2016-09-04 to 2018-10-17**.

---

## Data Quality and Validation

Validation was completed before any business conclusions were drawn:

- **Duplicate source file:** `geolocation_change_log.csv.xlsx` was found to be a **byte-for-byte duplicate of the orders table**, not real geolocation data, and was excluded from the analysis.
- **No full-row duplicates** in any table, and primary keys are unique where expected.
- **Zero orphaned records** across all checked foreign-key relationships.
- **Join checks passed:** no rows were lost or duplicated after joining, and revenue was unchanged.
- **Legitimate nulls preserved:** missing delivery timestamps (for example, 2,965 missing customer-delivery dates) reflect orders that were not delivered, so they were excluded only from calculations that need them.
- **Date logic:** no approval timestamps precede purchase. **23 orders** have carrier-pickup dates later than customer-delivery dates; they were kept, documented, and excluded from the carrier-leg metric.
- **Review integrity:** all review scores are in the range 1-5. 546 orders have more than one review, so scores are averaged per order.
- **Outliers** were scanned and the highest-priced items checked for plausibility (for example, large appliances and computers).
- **Customer identity:** `customer_unique_id` (a person) is used for repeat-purchase analysis, because `customer_id` is a per-order key.
- **Categories:** 610 products with no category are labeled `unknown`, and 2 categories without an English translation were kept in Portuguese.

---

## Methodology

| Concept | Definition used |
|---|---|
| **Revenue** | Sum of item `price` for **delivered** orders. Freight is tracked separately and is not counted as revenue. |
| **Average order value** | Item price per delivered order, averaged across delivered orders |
| **Delivery time** | Days from `order_purchase_timestamp` to `order_delivered_customer_date` |
| **Late delivery** | Delivered on a calendar day after `order_estimated_delivery_date` |
| **Customer** | `customer_unique_id` |
| **Review score (per order)** | Average of all review rows on the order |

Workflow: **Load → Validate → Clean → Integrate → Engineer features → Analyze → Visualize → Insights → Recommendations**.

---

## Tech Stack

| Technology | Role |
|---|---|
| Python | Core analysis language |
| Pandas, NumPy | Cleaning, joins, aggregation, numerical work |
| OpenPyXL | Reading the Excel source files |
| Matplotlib, Seaborn | Static visualizations |
| Jupyter Notebook | Reproducible analysis and documentation |
| MySQL 8.0+ | Relational schema and analytical data extraction |
| HTML, JavaScript, Chart.js | Interactive executive dashboard |
| Git / GitHub | Version control and presentation |

---

## Repository Structure

```text
Brazillian-E-commerce-Dataset/
├── Dashboard/
│   └── olist_dashboard_full.html
├── Data/                     # cleaned source tables (.xlsx)
├── Notebooks/
│   └── Brazillian-Ecommerce-Analytics.ipynb
├── SQL/
│   ├── schema.sql
│   └── extract_analytics_data.sql
├── Visualizations/           # 15 charts (PNG)
└── README.md
```

- **Notebooks/** holds the main analytical document: validation, cleaning, analysis, insights, and recommendations, with Markdown explanations throughout.
- **SQL/** holds `schema.sql` (the normalized MySQL schema with keys and indexes) and `extract_analytics_data.sql` (queries that pull an analysis-ready, order-item-level table out of the schema).
- **Visualizations/** holds the charts generated by the notebook.

---

## How to Reproduce

**1. Clone the repository**

```bash
git clone https://github.com/JLAnalystDev/Brazillian-E-commerce-Dataset.git
cd Brazillian-E-commerce-Dataset
```

**2. Install dependencies**

```bash
pip install pandas numpy openpyxl matplotlib seaborn jupyter
```

**3. Run the notebook**

```bash
cd Notebooks
jupyter notebook Brazillian-Ecommerce-Analytics.ipynb
```

The notebook reads the data from `../Data/Clean Data` by default. To point it elsewhere, set the environment variables `OLIST_DATA_DIR` (input data) and `OLIST_VIZ_DIR` (chart output) before launching.

**4. (Optional) Rebuild the database in MySQL**

Run `SQL/schema.sql`, import the eight cleaned tables, then run `SQL/extract_analytics_data.sql`.

**5. Explore the dashboard**

Open `Dashboard/olist_dashboard_full.html` in a browser.

---

## Limitations

- **Historical data:** September 2016 to October 2018 only; it does not describe the marketplace today.
- **No profit data:** revenue is not profit, because the dataset has no cost information.
- **No true geolocation:** the supplied geolocation file was a duplicate of orders, so geography is limited to city and state.
- **Observational analysis:** relationships such as delays and low reviews do not prove causation.
- **Limited customer window:** the period is too short for reliable customer-lifetime-value analysis.
- **Anonymized customers:** there are no demographic attributes beyond location.

---

## Dataset Attribution and License

This project uses the **Brazilian E-Commerce Public Dataset by Olist**, published on Kaggle. Please credit Olist when sharing the data or derived materials.

This repository is for educational and portfolio purposes. The original dataset remains subject to its own license and usage terms, so review them before redistributing the source data.

---

## Author

**James Loyd Tapdasan** · [GitHub](https://github.com/JLAnalystDev)
