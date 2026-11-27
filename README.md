
# Dunelm Customer Analytics & RFM Segmentation

<p align="center">
  <img src="images/dunelm-logo.png" width="220">
</p>

<p align="center">
  <b>Understand Customers. Drive Revenue. Improve Retention.</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/SQL_Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white">
  <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white">
  <img src="https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white">
  <img src="https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black">
  <img src="https://img.shields.io/badge/Power_Query-217346?style=for-the-badge">
  <img src="https://img.shields.io/badge/DAX-005747?style=for-the-badge">
  <img src="https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white">
</p>

---

## Project Overview

This end-to-end customer analytics project focuses on understanding customer purchasing behaviour, identifying high-value customers, analysing revenue performance, and identifying customers who may have stopped purchasing.

The project uses RFM (Recency, Frequency, and Monetary) analysis to classify customers into meaningful business segments and support targeted marketing and customer retention strategies.

An interactive three-page Power BI dashboard helps business stakeholders explore customer behaviour and make data-driven decisions.

> Disclaimer: This is a Dunelm-inspired portfolio project using the publicly available UCI Online Retail II dataset. It does not represent actual Dunelm company data or an official company initiative.

---

## Business Problem

Retail businesses often collect large amounts of transaction data but struggle to understand which customers contribute the most revenue and which customers are becoming inactive.

Without proper customer segmentation, businesses may:

- Spend marketing budgets on the wrong customers.
- Fail to identify valuable customers.
- Lose customers due to delayed retention efforts.
- Apply the same marketing strategy to every customer.
- Lack visibility into customer and revenue performance.

---

## Proposed Solution

Develop an end-to-end customer intelligence solution that transforms historical transaction data into actionable business insights.

The solution helps the business:

- Identify high-value and loyal customers.
- Recognise inactive and at-risk customers.
- Understand revenue contribution by customer segment.
- Analyse customer performance across geographic markets.
- Support personalised marketing campaigns.
- Improve customer retention strategies.

---

## Business Requirements

The project was developed around the following business questions:

1. Who are the most valuable customers?
2. Which customer segments generate the highest revenue?
3. Which customers have stopped purchasing?
4. How does revenue change across months, quarters, and years?
5. How does customer value differ across countries?
6. What actions should the business take for each customer segment?

[View Business Requirements Document](documents/Dunelm_BRD_Manikanta.docx)

[View Client Explanation Document](documents/Dunelm_Client_Explanation.docx)

---

## Dataset Information

| Attribute | Description |
|---|---|
| Dataset | Online Retail II |
| Source | UCI Machine Learning Repository |
| Original Records | 1,067,371 |
| Period | December 2009 – December 2011 |
| Industry | Retail and E-Commerce |
| Currency | British Pound (GBP) |
| Data Type | Historical customer transactions |

Dataset Source:

https://archive.ics.uci.edu/dataset/502/online+retail+ii

### Dataset Attributes

- Invoice
- StockCode
- Description
- Quantity
- InvoiceDate
- Price
- Customer_ID
- Country

---

## Project Workflow

```mermaid
flowchart TD
    A[UCI Online Retail II Dataset] --> B[SQL Server]
    B --> C[Data Cleaning and Validation]
    C --> D[Python and Pandas]
    D --> E[RFM Analysis]
    E --> F[Customer Segmentation]
    F --> G[Rule-Based Churn Identification]
    G --> H[Merge Customer and Transaction Data]
    H --> I[CSV Export]
    I --> J[Power Query]
    J --> K[Data Modeling and DAX]
    K --> L[Power BI Dashboard]
    L --> M[Business Insights and Recommendations]
```

---

## Tools and Technologies

| Technology | Purpose |
|---|---|
| SQL Server | Data extraction, cleaning and validation |
| Python | Customer behaviour analysis |
| Pandas | Data transformation and RFM scoring |
| Jupyter Notebook | Analytical development |
| Power Query | Data preparation and transformation |
| Power BI | Interactive dashboard development |
| DAX | Business metrics and calculations |
| GitHub | Project documentation and version control |

---

## Data Cleaning and Preparation

SQL and Python were used to prepare the transaction data for analysis.

The preparation process included:

- Combining historical transaction datasets.
- Identifying and removing duplicate records.
- Handling missing customer identifiers.
- Filtering non-positive purchase quantities.
- Validating transaction information.
- Creating revenue and invoice month columns.
- Preparing customer-level analytical data.
- Exporting the final dataset for Power BI.

---

## RFM Analysis

RFM analysis is a customer segmentation technique used to understand purchasing behaviour.

| Metric | Business Meaning |
|---|---|
| Recency (R) | Number of days since the customer's last purchase |
| Frequency (F) | Number of distinct purchase transactions |
| Monetary (M) | Total revenue generated by the customer |

Customers are assigned scores from 1 to 5 based on their purchasing behaviour.

A higher score represents stronger performance for the respective metric.

### Customer Segmentation

| Segment | Customer Behaviour | Recommended Action |
|---|---|---|
| Champions | Recent, frequent and high-spending customers | VIP rewards and exclusive offers |
| Loyal | Customers with consistent purchase behaviour | Loyalty programmes |
| At Risk | Previously frequent customers who are becoming inactive | Personalised retention campaigns |
| New | Recent customers with low purchase frequency | Welcome and repeat-purchase offers |
| Needs Attention | Customers with moderate recency and low frequency | Targeted promotions |
| Lost | Customers with low recency and frequency scores | Low-cost reactivation campaigns |

---

## Churn Identification

The project uses a rule-based approach to identify inactive customers.

Customers who have not purchased for more than 90 days as of the analysis reference date are flagged as churned.

This helps the business identify customers who may require retention or reactivation efforts.

This is a business-rule-based classification, not a machine learning churn prediction model.

---

## Data Model

```mermaid
erDiagram
    CALENDAR ||--o{ CUSTOMER_TRANSACTIONS : filters

    CALENDAR {
        date Date PK
        int Year
        string Month
        int MonthNo
        string Quarter
        string YearMonth
    }

    CUSTOMER_TRANSACTIONS {
        string Invoice
        string StockCode
        string Customer_ID
        date OrderDate FK
        string Country
        int Quantity
        float Price
        float Revenue
        int Recency
        int Frequency
        float Monetary
        int R_Score
        int F_Score
        int M_Score
        string Segment
        boolean IsChurned
    }
```

The model connects a Calendar table to the transaction dataset through a one-to-many relationship.

Customer-level RFM attributes are merged with transaction records to support customer segmentation and revenue analysis.

---

## Key Performance Indicators

| KPI | Business Purpose |
|---|---|
| Total Customers | Measures the number of unique customers |
| Total Revenue | Measures sales revenue from included transactions |
| Total Orders | Measures distinct purchase invoices |
| Churned Customers | Identifies customers flagged as inactive |
| Churned Percentage | Measures the proportion of churn-flagged customers |
| Average Customer Value | Measures average revenue per customer |
| Average RFM Scores | Evaluates customer behaviour across segments |

---

## Power BI Dashboard

The dashboard consists of three interactive report pages designed using a consistent Dunelm-inspired green and white theme.

### Page 1 — Home

<p align="center">
  <img src="images/Home.png" width="100%">
</p>

The home page provides:

- Project introduction.
- Navigation to Business Overview.
- Navigation to RFM Analysis.
- Key business metrics glossary.
- User-friendly report navigation.

### Page 2 — Business Overview

<p align="center">
  <img src="images/Business_Overview.png" width="100%">
</p>

The Business Overview page provides management with a consolidated view of customer and revenue performance.

Key features:

- Total Customers
- Total Revenue
- Churned Percentage
- Average Customer Value
- Revenue by Customer Segment
- Revenue by Churn Status
- Revenue and Customer toggle
- Monthly, Quarterly and Yearly Revenue Analysis
- Interactive slicers

### Page 3 — RFM Analysis

<p align="center">
  <img src="images/RFM_Analysis.png" width="100%">
</p>

The RFM Analysis page provides detailed insights into customer purchasing behaviour.

Key features:

- Segment Performance Summary
- Customer Count by Segment
- Revenue Contribution by Segment
- Average Recency, Frequency and Monetary Scores
- Average Customer Value by Segment and Country
- Churn-Flagged Customer Percentage by Month
- Churn-Flagged Customer Percentage by Quarter
- Churn-Flagged Customer Percentage by Year

---

## Dashboard Interactivity

The dashboard supports:

- Month, Quarter and Year filters.
- Country-based analysis.
- Customer segment filtering.
- Churn status filtering.
- Dynamic field parameters.
- Cross-filtering between visuals.
- Clear All Slicers functionality.
- Page navigation buttons.

---

## Business Recommendations

### Customer Retention

Prioritise customers classified as At Risk through personalised offers and targeted communication.

### Customer Loyalty

Reward Champions and Loyal customers with exclusive benefits and loyalty programmes.

### Customer Development

Encourage New customers to make repeat purchases through welcome offers and personalised recommendations.

### Marketing Optimisation

Allocate marketing resources based on customer value and purchasing behaviour rather than applying a uniform strategy.

### Revenue Growth

Focus on high-value customer segments while developing strategies to increase the purchasing frequency of other customers.

---

## Business Impact

The proposed analytical solution can help businesses:

- Improve visibility into customer behaviour.
- Identify revenue-generating customer segments.
- Support customer retention decisions.
- Improve marketing budget allocation.
- Enable targeted customer engagement.
- Support data-driven business decisions.

These are expected business benefits, not measured outcomes from an implemented commercial campaign.

---

## Project Limitations

- The dataset contains historical transactions rather than real-time business data.
- The churn flag is based on a fixed 90-day inactivity rule.
- RFM scores and churn status are calculated using a fixed reference date.
- Historical dashboard filters do not dynamically recalculate past churn status.
- Wholesale and individual customers are not separately identified.
- The analysis does not establish the actual impact of marketing campaigns.

---

## Project Structure

```text
Dunelm-Customer-Analytics/
│
├── README.md
│
├── documents/
│   ├── Dunelm_BRD_Manikanta.docx
│   └── Dunelm_Client_Explanation.docx
│
├── data/
│   ├── Raw_Data/
│   └── Processed_Data/
│       └── DunelmCustomerAnalytics.csv
│
├── sql/
│   ├── 01_Data_Extraction.sql
│   ├── 02_Data_Cleaning.sql
│   └── 03_Data_Validation.sql
│
├── notebooks/
│   └── RFM_Customer_Analysis.ipynb
│
├── dashboard/
│   ├── Dunelm_Customer_Analytics.pbix
│   └── Dunelm_Customer_Analytics.pdf
│
└── images/
    ├── dunelm-logo.png
    ├── Home.png
    ├── Business_Overview.png
    └── RFM_Analysis.png
```

---

## Future Enhancements

- Machine learning-based churn prediction.
- Customer lifetime value prediction.
- Monthly RFM snapshots.
- Market basket analysis.
- Personalised product recommendations.
- Automated data refresh.
- Marketing campaign performance tracking.

---

## Author

**Ammuturi Manikanta**

Data Analyst | SQL | Python | Power BI | Business Intelligence

Passionate about transforming raw data into meaningful business insights and solving real-world business problems through analytics.

---

<p align="center">
  <b>Turning Customer Data into Business Decisions</b>
</p>

<p align="center">
  ⭐ If you found this project useful, consider starring the repository.
</p>

