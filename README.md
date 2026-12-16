# E-COMMERCE-AND-FUNNEL-ANALYSIS.
E-commerce customer behaviour analysis and purchase propensity prediction using Python, SQL, and Power BI.


# 🛒 E-Commerce Funnel Analysis & Purchase Prediction

An end-to-end data analytics and machine learning project focused on understanding e-commerce customer behaviour, analysing purchase funnels, identifying cart abandonment, and predicting customer purchase likelihood.

This project combines **Python, SQL, Machine Learning, and Power BI** to turn customer activity data into meaningful business insights.

---

## 🎯 Project Objectives

- 📊 Analyse customer engagement and shopping behaviour.
- 🛍️ Understand the journey from product views to cart additions and purchases.
- 🚨 Identify cart abandonment patterns.
- 🤖 Build a Machine Learning model to predict purchase likelihood.
- 💡 Generate actionable insights to help improve e-commerce conversions.

---

## 🧰 Tech Stack

| Area | Technologies |
|---|---|
| Programming | Python |
| Data Analysis | Pandas, NumPy |
| Data Visualisation | Matplotlib, Seaborn |
| Database | SQLite |
| SQL Analysis | CTEs, CASE WHEN, GROUP BY, Aggregate Functions |
| Machine Learning | Scikit-learn, Logistic Regression |
| Dashboard | Microsoft Power BI |
| Development | VS Code, Jupyter Notebook |
| Version Control | Git & GitHub |

---

## 📁 Dataset Overview

The project uses customer-level e-commerce behaviour data.

- **Total Records:** 29,094
- **Features:**
  - `user_id` – Unique customer identifier.
  - `total_views` – Total product views by a customer.
  - `total_carts` – Total cart additions.
  - `total_removes` – Total cart removals.
  - `made_purchase` – Purchase status (1 = Purchased, 0 = Not Purchased).

**Target Variable:** `made_purchase`

---

## 🔍 Project Workflow

### 1️⃣ Data Analysis & Preparation – Python

- Loaded the dataset using Pandas.
- Inspected data structure and feature distributions.
- Analysed customer activity and purchasing patterns.
- Prepared features and target variable for Machine Learning.

### 2️⃣ SQL-Based Funnel Analysis – SQLite

Created a local SQLite database and performed customer behaviour analysis using SQL.

Key SQL concepts used:

- **CTEs (Common Table Expressions):** Structured complex queries into manageable steps.
- **CASE WHEN:** Created conditional customer segments.
- **GROUP BY:** Analysed customer purchase and engagement categories.
- **Aggregate Functions:** Used COUNT, SUM and ROUND for business metrics.
- **Conditional Aggregation:** Calculated funnel activity and conversion metrics.

Key analyses:
- Customer overview and purchase distribution.
- Product views, cart additions and completed purchases.
- Cart abandonment identification.
- Customer engagement segmentation.
- Funnel conversion rate analysis.

### 3️⃣ Machine Learning – Purchase Propensity Model 🤖

Developed a **Logistic Regression classification model** to estimate whether a customer is likely to complete a purchase.

Model development included:

- Train-test split with stratification.
- Feature scaling using StandardScaler.
- Handling class imbalance using `class_weight='balanced'`.
- Model evaluation using:
  - Accuracy
  - Precision
  - Recall
  - F1-score
  - ROC-AUC
  - Confusion Matrix
- Probability threshold comparison to understand classification trade-offs.

### 4️⃣ Business Intelligence – Power BI Dashboard 📊

Built an interactive dashboard to present key business metrics and customer behaviour patterns.

Dashboard includes:

- 👥 Total Customers
- 👀 Total Product Views
- 🛒 Total Cart Additions
- 💳 Total Purchases
- 📈 Purchase Conversion Rate
- 🚨 Cart Abandonment
- 📊 Customer Engagement Overview
- 🍩 Purchase vs. Non-Purchase Distribution
- 🛍️ Cart Activity by Purchase Status
- 📋 Cart Abandonment Details

---

## 📌 Key Business Insights

Based on the dataset:

| Metric | Result |
|---|---:|
| Total Customers | 29,094 |
| Total Purchases | 1,791 |
| Non-Purchasing Customers | 27,303 |
| Total Product Views | 141,431 |
| Total Cart Additions | 6,334 |
| Cart Abandonment | 1,781 |
| Purchase Conversion Rate | 6.16% |

**Key Observation:** Only approximately 6.16% of customers completed a purchase, highlighting an opportunity to investigate customer drop-offs and improve conversion.

---

## 📂 Repository Structure

```text
E-Commerce-and-Funnel-Analysis/
│
├── notebooks/
│   └── propensity_model.ipynb
│
├── sql_scripts/
│   ├── ecommerce.db
│   └── funnel_analysis.sql
│
├── user_behavior_ml.csv
├── dashboard.png
└── README.md
```

---

## 🖼️ Dashboard Preview

![Power BI Dashboard](dashboard.png)

---

## 🚀 Conclusion

This project demonstrates an end-to-end analytics workflow by combining SQL-based business analysis, Python-based data exploration, Logistic Regression modelling, and Power BI visualisation.

The objective is not just to analyse customer activity, but to understand purchasing behaviour, identify potential conversion issues, and use predictive analytics to support better business decisions.

---

⭐ If you find this project interesting, feel free to explore the repository!
👨‍💻 **Author:** Tavinder Singh
