# Brazilian E-Commerce Business Analytics

An end-to-end data analytics project using the Brazilian E-Commerce Public Dataset by Olist. The project analyzes sales, products, customers, sellers, payments, delivery performance, geography, and customer satisfaction using Python, SQL, Jupyter Notebook, visualizations, and an interactive dashboard.

The goal is to transform raw relational e-commerce data into validated analysis, meaningful business insights, and actionable recommendations through a reproducible analytics workflow.

## 1. Project Overview

This project analyzes the Brazilian E-Commerce Public Dataset by Olist, a real-world anonymized dataset containing information about orders placed through the Olist marketplace.

The project covers the complete analytical process:

```
Raw Data
    ↓
Data Cleaning
    ↓
Data Validation
    ↓
SQL / Relational Analysis
    ↓
Data Integration
    ↓
Exploratory Data Analysis
    ↓
Business Analysis
    ↓
Visualization
    ↓
Dashboard
    ↓
Business Insights
    ↓
Recommendations
```

The analysis focuses on understanding how the marketplace performs commercially and operationally, including sales trends, product performance, customer behavior, seller performance, payment preferences, delivery reliability, and customer satisfaction.

## 2. Business Problem

Olist operates across multiple sellers, products, customers, and geographic regions. Understanding how these components interact is important for evaluating marketplace performance and identifying areas for improvement.

This project investigates the following business questions:

- How is the business performing overall, and how has performance changed over time?
- Which product categories generate the most revenue?
- Which product categories generate the highest sales volume?
- Where are Olist's customers geographically concentrated?
- Does customer concentration correspond with revenue concentration?
- Which sellers are the strongest performers?
- How concentrated is revenue among sellers?
- How long does delivery typically take?
- How reliable is delivery compared with the estimated delivery date?
- Is delivery performance associated with customer satisfaction?
- Which payment methods are most commonly used?
- How do customers prefer to pay in terms of installments?
- Which geographic areas, categories, or customer segments represent potential growth opportunities?
- What factors are associated with poor customer experiences?

The objective is not simply to produce charts. The project translates analytical results into findings and recommendations that could support commercial and operational decision-making.

## 3. Analytical Scope

The project covers several major areas of e-commerce analytics.

**Sales Performance**
- Revenue analysis
- Order volume
- Average order value
- Monthly sales trends
- Revenue growth patterns
- Sales performance over time

**Product Analysis**
- Product category performance
- Revenue by category
- Sales volume by category
- Top-performing products and categories
- Category concentration

**Customer Analysis**
- Customer distribution
- Customer purchasing behavior
- Repeat-customer analysis
- Customer monetary value
- RFM-style customer segmentation

**Geographic Analysis**
- Customer distribution by state
- Customer distribution by city
- Seller distribution by state
- Revenue concentration by geography
- Potential geographic opportunities

**Seller Analysis**
- Seller order volume
- Seller revenue
- Top-performing sellers
- Seller concentration
- Seller geographic distribution

**Delivery and Logistics**
- Delivery time
- Median delivery time
- Estimated versus actual delivery
- On-time delivery rate
- Late delivery analysis
- Delivery performance by category and geography

**Customer Satisfaction**
- Review score distribution
- Average review score
- Review performance by category
- Delivery performance versus review scores
- Low-rating patterns

**Payment Analysis**
- Payment method usage
- Payment value
- Installment behavior
- Payment patterns
- Payment methods by order value

## 4. Data Architecture

The Olist dataset consists of multiple relational tables connected through shared identifiers.

```
                         ┌──────────────────┐
                         │    CUSTOMERS     │
                         │   customer_id    │
                         │ customer_unique  │
                         └────────┬─────────┘
                                  │
                                  │ customer_id
                                  ▼
                         ┌──────────────────┐
                         │      ORDERS      │
                         │     order_id     │
                         └────────┬─────────┘
                                  │
                 ┌────────────────┼────────────────┐
                 │                │                │
                 │ order_id       │ order_id       │ order_id
                 ▼                ▼                ▼
        ┌────────────────┐ ┌───────────────┐ ┌───────────────┐
        │  ORDER ITEMS   │ │   PAYMENTS    │ │    REVIEWS    │
        │    order_id    │ │   order_id    │ │   review_id   │
        │   product_id   │ │ payment_type  │ │ review_score  │
        │    seller_id   │ │ payment_value │ │               │
        └───────┬────────┘ └───────────────┘ └───────────────┘
                │
          ┌─────┴─────┐
          │           │
          ▼           ▼
   ┌────────────┐ ┌────────────┐
   │  PRODUCTS  │ │  SELLERS   │
   │ product_id │ │ seller_id  │
   │ category   │ │ location   │
   └──────┬─────┘ └────────────┘
          │
          │ product_category_name
          ▼
   ┌────────────────────────┐
   │ CATEGORY TRANSLATION   │
   │ Portuguese → English   │
   └────────────────────────┘
```

`orders` serves as the central transaction table. It connects customers with order items, payments, and reviews. Order items connect individual transactions to products and sellers.

The relationships were validated before performing analytical joins.

## 5. Dataset

The project uses nine supplied source files.

| File | Purpose |
|---|---|
| `olist_orders_dataset.csv.xlsx` | Order lifecycle and timestamps |
| `olist_order_items_dataset.csv.xlsx` | Products, sellers, prices, and freight per order item |
| `olist_order_payments_dataset.csv.xlsx` | Payment methods, values, and installments |
| `olist_order_reviews_dataset.csv.xlsx` | Customer reviews and review scores |
| `olist_customers_dataset.csv.xlsx` | Customer identifiers and geographic information |
| `olist_products_dataset.csv.xlsx` | Product categories and physical attributes |
| `olist_sellers_dataset.csv.xlsx` | Seller identifiers and geographic information |
| `product_category_name_translation.csv.xlsx` | Portuguese-to-English category translation |
| `geolocation_change_log.csv.xlsx` | Identified as a duplicate of the orders dataset |

The observed order history covers approximately September 2016 to October 2018.

Exact row counts, column counts, data types, and validation results are calculated programmatically in the notebook.

## 6. Data Quality and Preparation

The raw and cleaned datasets are included in the repository to make the analytical workflow transparent and reproducible.

Data validation includes:

- Missing-value analysis
- Duplicate detection
- Primary-key validation
- Numeric-value validation
- Categorical consistency
- Referential integrity
- Date-range validation
- Date-logic validation
- Outlier detection
- Duplicate-file detection
- Join validation

**Important Data Quality Finding**

The file `geolocation_change_log.csv.xlsx` was found to be a byte-for-byte duplicate of the orders dataset rather than genuine geolocation data.

It was therefore excluded from the analytical model.

**Missing Values**

Legitimate missing values were preserved rather than automatically removed.

For example, missing delivery timestamps can represent orders that were never approved, shipped, or delivered.

These records were excluded only from calculations that require the relevant timestamp.

**Customer Identification**

The project distinguishes between `customer_id` and `customer_unique_id`.

`customer_unique_id` is used as the more stable customer-level identifier for repeat-purchase and customer-behavior analysis.

## 7. Tech Stack

| Technology | Role |
|---|---|
| Python | Core data analysis language |
| Pandas | Data cleaning, transformation, joining, and aggregation |
| NumPy | Numerical operations |
| OpenPyXL | Reading Excel source files |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| Jupyter Notebook | Reproducible analysis and documentation |
| SQL | Relational querying and analytical validation |
| Power BI | Interactive business dashboard |
| Git / GitHub | Version control and project presentation |

## 8. Project Structure

```
Brazilian-Ecommerce-Analytics/
│
├── Data/
│   ├── Raw Data/
│   │   ├── olist_orders_dataset.csv
│   │   ├── olist_order_items_dataset.csv
│   │   ├── olist_order_payments_dataset.csv
│   │   ├── olist_order_reviews_dataset.csv
│   │   ├── olist_customers_dataset.csv
│   │   ├── olist_products_dataset.csv
│   │   ├── olist_sellers_dataset.csv
│   │   ├── product_category_name_translation.csv
│   │   └── geolocation_change_log.csv
│   │
│   └── Clean Data/
│       ├── olist_orders_dataset.csv.xlsx
│       ├── olist_order_items_dataset.csv.xlsx
│       ├── olist_order_payments_dataset.csv.xlsx
│       ├── olist_order_reviews_dataset.csv.xlsx
│       ├── olist_customers_dataset.csv.xlsx
│       ├── olist_products_dataset.csv.xlsx
│       ├── olist_sellers_dataset.csv.xlsx
│       ├── product_category_name_translation.csv.xlsx
│       └── geolocation_change_log.csv.xlsx
│
├── Notebook/
│   └── Brazilian-Ecommerce-Analytics.ipynb
│
├── SQL/
│   └── analysis_queries.sql
│
├── Visualizations/
│   ├── sales/
│   ├── products/
│   ├── customers/
│   ├── sellers/
│   ├── delivery/
│   ├── payments/
│   └── reviews/
│
├── Dashboard/
│   └── Olist-Ecommerce-Dashboard.pbix
│
└── README.md
```

**Repository Components**

- **Data/Raw Data/** — Contains the original source datasets before cleaning.
- **Data/Clean Data/** — Contains the cleaned datasets used for the final analysis.
- **Notebook/** — Contains the complete Jupyter Notebook documenting the analytical workflow from validation through business recommendations.
- **SQL/** — Contains SQL queries used for relational analysis, aggregation, validation, and supporting analytical work.
- **Visualizations/** — Contains the charts generated during the analysis and selected visuals used to communicate findings.
- **Dashboard/** — Contains the final interactive Power BI dashboard used to present the major business metrics and findings.

## 9. Data Analysis Workflow

The project follows a reproducible analytical workflow.

**Step 1 — Data Loading**
The nine source tables are loaded into Python using Pandas.

**Step 2 — Data Validation**
The structure, data types, missing values, duplicates, keys, relationships, and date logic are checked.

**Step 3 — Data Cleaning**
Invalid or problematic values are investigated and corrected where appropriate.

**Step 4 — Data Integration**
Related tables are joined using validated keys such as: `customer_id`, `order_id`, `product_id`, `seller_id`, `product_category_name`.

**Step 5 — Feature Engineering**
Additional analytical variables are created where required, including metrics related to: revenue, delivery duration, delivery delay, customer purchasing frequency, customer monetary value, repeat purchasing.

**Step 6 — Exploratory Analysis**
The data is examined through statistical summaries and visualizations.

**Step 7 — Business Analysis**
The analytical results are organized around the project's business questions.

**Step 8 — Visualization**
Important findings are communicated through charts and dashboard components.

**Step 9 — Business Insights**
Patterns are interpreted from a commercial and operational perspective.

**Step 10 — Recommendations**
Actionable recommendations are developed from the evidence identified during analysis.

## 10. SQL Analysis

SQL is used to demonstrate relational data analysis and querying across the Olist datasets.

Analytical SQL tasks include:

- Joining related tables
- Aggregating sales
- Ranking sellers
- Analyzing product categories
- Calculating customer metrics
- Examining payment behavior
- Validating relationships
- Supporting business-question analysis

SQL queries are stored separately in `SQL/analysis_queries.sql`.

This allows the relational analysis to be reviewed independently from the Python notebook.

## 11. Jupyter Notebook

The Jupyter Notebook serves as the primary analytical document for the project.

It contains:

- Project overview
- Business problem
- Dataset documentation
- Data architecture
- Data loading
- Data validation
- Data preparation
- Exploratory data analysis
- Business-question analysis
- Visualizations
- Key findings
- Business insights
- Recommendations
- Conclusion

Each major section includes Markdown explanations describing why the analysis is being performed, the methodology used, and how the results should be interpreted.

## 12. Visualizations

The project includes visualizations covering major analytical areas such as:

- Revenue trends
- Order trends
- Product category performance
- Customer distribution
- Geographic concentration
- Seller performance
- Delivery performance
- Review scores
- Payment methods
- Installment behavior

The `Visualizations/` directory contains selected charts generated during the analysis.

## 13. Dashboard

An interactive Power BI dashboard summarizes the most important business metrics and analytical findings.

The dashboard is designed to provide an executive-level overview of:

- Revenue
- Orders
- Average order value
- Product performance
- Customer geography
- Seller performance
- Delivery performance
- Customer satisfaction
- Payment behavior

**Dashboard Preview**

_Add screenshots here:_

`[ Dashboard Screenshot ]`

`[ Dashboard Screenshot ]`

The Power BI project file is located in `Dashboard/`.

## 14. Key Findings

The final findings are based on the validated and integrated datasets.

**Sales Performance**
The analysis identifies the overall revenue and order trends throughout the observed period and highlights significant changes in marketplace activity.

**Product Performance**
Category-level analysis identifies the products and categories contributing the greatest sales volume and revenue.

**Customer Geography**
Customer analysis identifies geographic areas where marketplace activity is concentrated and evaluates whether customer concentration corresponds with revenue concentration.

**Seller Performance**
Seller analysis identifies high-performing sellers and evaluates the concentration of marketplace revenue across the seller base.

**Delivery Performance**
Delivery analysis measures typical delivery duration and compares actual delivery dates with estimated delivery dates to evaluate logistics reliability.

**Customer Satisfaction**
Review analysis examines customer ratings and investigates the relationship between delivery performance and customer satisfaction.

**Payment Behavior**
Payment analysis identifies the most frequently used payment methods and examines installment behavior.

Detailed numerical results and supporting charts are available in the Jupyter Notebook and dashboard.

## 15. Business Insights

The analysis translates statistical results into business-oriented observations.

**Commercial Performance**
High-performing categories can be prioritized for promotional activity, inventory planning, and seller development.

**Geographic Concentration**
Strong customer concentration can indicate established market demand while also highlighting regions that may require further investigation for expansion opportunities.

**Seller Ecosystem**
Revenue concentration among a small number of sellers may represent both an opportunity for strategic seller partnerships and a potential dependency risk.

**Logistics**
Delivery delays can be investigated as a potential contributor to poor customer experiences, particularly when lower review scores are observed alongside late deliveries.

**Payment Behavior**
Payment and installment preferences provide insight into customer purchasing behavior and can inform promotional and pricing strategies.

## 16. Business Recommendations

Recommendations are based on the evidence identified during the analysis.

**Prioritize high-performing product categories**
Focus commercial and promotional efforts on categories demonstrating strong revenue and sales performance.

**Monitor delivery performance**
Identify sellers, regions, and categories with consistently poor delivery performance.

**Investigate low customer ratings**
Examine delivery, product categories, and other available variables associated with poor customer experiences.

**Explore geographic opportunities**
Evaluate regions with lower marketplace activity for potential customer and seller expansion.

**Monitor seller revenue concentration**
Maintain strong relationships with high-performing sellers while encouraging a diversified seller ecosystem.

**Use payment behavior strategically**
Consider installment and payment-method preferences when developing promotions and pricing strategies.

## 17. Engineering and Analytical Decisions

**Relational Structure**
The original multi-table structure was preserved rather than immediately flattening all data into a single dataset. This maintains the relationships between customers, orders, products, sellers, payments, and reviews.

**Data Validation Before Analysis**
Data-quality checks were performed before relying on the data for business conclusions.

**Legitimate Nulls**
Missing values were evaluated according to their business meaning rather than automatically removed.

**Customer Identification**
`customer_unique_id` was used when analysis required identification of the same customer across multiple orders.

**Duplicate Source File**
The geolocation file was verified against the orders dataset and excluded after being identified as a duplicate.

**Observational Relationships**
Associations discovered during the analysis are not automatically interpreted as causal relationships. For example, an observed relationship between delivery delays and review scores does not prove that delivery delays alone caused lower ratings.

## 18. Data Validation and Testing

Traditional software unit testing is not the primary testing approach for this project.

Instead, analytical correctness is supported through structured data-quality validation.

The notebook checks:

- Full-row duplicates
- Primary-key uniqueness
- Invalid numeric values
- Review-score validity
- Payment categories
- Order statuses
- Geographic values
- Foreign-key relationships
- Orphaned records
- Date ordering
- Date ranges
- Outliers
- Duplicate source files
- Join behavior

The validation process found zero orphaned records across the checked foreign-key relationships.

A minor inconsistency was identified in which 23 orders contained carrier-pickup timestamps later than customer-delivery timestamps. These records were retained and documented because the available data does not provide enough information to determine the original cause.

## 19. Limitations

**Historical Data**
The dataset represents historical Olist marketplace activity and does not describe current marketplace performance.

**Limited Customer Information**
Customer information is anonymized and does not contain extensive demographic attributes.

**No True Geolocation Data**
The supplied geolocation file was identified as a duplicate of the orders dataset. Geographic analysis is therefore limited to the available customer and seller location fields.

**Limited Profitability Analysis**
Revenue and transaction values are available, but complete operating costs are not.

Therefore: Revenue ≠ Profit

The project does not claim to measure true business profitability.

**Observational Analysis**
The findings identify relationships and patterns within the data but do not establish causation.

**Historical Customer Window**
The observation period limits the ability to measure very long-term customer lifetime behavior.

## 20. Future Improvements

Potential extensions include:

- Expand the Power BI dashboard
- Add automated data-quality checks
- Build reusable SQL analytical views
- Develop advanced customer segmentation
- Improve RFM segmentation
- Perform customer lifetime value analysis
- Develop sales forecasting
- Investigate delivery-delay prediction
- Build automated ETL pipelines
- Add geographic mapping
- Automate dashboard refreshes
- Deploy the analytics project as an interactive web application

## 21. Project Deliverables

| Component | Status |
|---|---|
| Raw Dataset | Complete |
| Cleaned Dataset | Complete |
| Data Validation | Complete |
| SQL Analysis | Complete |
| Jupyter Notebook | Complete |
| Exploratory Data Analysis | Complete |
| Business Analysis | Complete |
| Visualizations | Complete |
| Key Findings | Complete |
| Business Recommendations | Complete |
| Power BI Dashboard | Complete |
| GitHub Documentation | Complete |

## 22. Conclusion

This project demonstrates an end-to-end approach to analyzing a real-world relational e-commerce dataset.

The analysis moves beyond treating the data as a collection of spreadsheets. The source tables are validated, cleaned, related through their keys, analyzed using both Python and SQL, visualized, and presented through an interactive dashboard.

The overall analytical process can be summarized as:

```
Raw Data
    ↓
Data Quality
    ↓
Data Preparation
    ↓
SQL + Python Analysis
    ↓
Visualization
    ↓
Dashboard
    ↓
Business Insights
    ↓
Recommendations
```

The project demonstrates practical skills in data cleaning, relational analysis, exploratory data analysis, visualization, business intelligence, and analytical communication.

## 23. Dataset Attribution

This project uses the Brazilian E-Commerce Public Dataset by Olist.

The original dataset should be properly attributed to its publisher when the dataset or derived materials are shared publicly.

## 24. License

This repository is intended for educational and portfolio purposes.

The original dataset remains subject to its original licensing and usage terms. Users should review the dataset's original terms before redistributing the source data.
