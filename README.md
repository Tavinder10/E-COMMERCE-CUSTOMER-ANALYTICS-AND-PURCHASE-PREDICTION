# E-COMMERCE-AND-FUNNEL-ANALYSIS.
E-commerce customer behaviour analysis and purchase propensity prediction using Python, SQL, and Power BI.


# 🛒 E-Commerce Funnel Analysis & Purchase Prediction

📊 An end-to-end data analytics and machine learning project that analyses customer shopping behaviour, identifies cart abandonment patterns, and predicts purchase likelihood using Logistic Regression.

## 🎯 Project Overview

E-commerce businesses attract large numbers of visitors, but only a small proportion convert into paying customers.

This project analyses customer interactions across the shopping funnel to understand purchasing behaviour, identify potential drop-off points, and generate actionable business insights.

It combines Python-based machine learning with an interactive Power BI dashboard.

## 🚀 Business Objectives

- 📈 Analyse customer engagement and shopping behaviour.
- 🛍️ Understand purchase vs. non-purchase patterns.
- 🛒 Identify cart abandonment trends.
- 🤖 Predict customer purchase likelihood.
- 💡 Generate data-driven recommendations to improve conversion.

## 🧰 Tech Stack

| Technology | Purpose |
|---|---|
| 🐍 Python | Data analysis and modelling |
| 🐼 Pandas & NumPy | Data manipulation |
| 🤖 Scikit-learn | Machine learning |
| 📊 Matplotlib & Seaborn | Data visualisation |
| 📉 Power BI | Interactive dashboard |
| 📓 Jupyter Notebook | Model development |

## 📂 Dataset

The dataset contains approximately 29,094 customer records.

| Feature | Description |
|---|---|
| `user_id` | Unique customer identifier |
| `total_views` | Total product views |
| `total_carts` | Products added to cart |
| `total_removes` | Products removed from cart |
| `made_purchase` | Purchase indicator (0/1) |

🎯 **Target Variable:** `made_purchase`

## ⚙️ Project Workflow

1. 📥 Data loading and preprocessing.
2. 🔍 Exploratory Data Analysis (EDA).
3. 📊 Customer engagement and funnel analysis.
4. 🧹 Feature scaling and train-test splitting.
5. 🤖 Logistic Regression model development.
6. 📈 Model evaluation.
7. 📊 Power BI dashboard development.
8. 💡 Business insights and recommendations.

## 🤖 Machine Learning Model

**Algorithm:** Logistic Regression

Model configuration:
- Class imbalance handling: `class_weight='balanced'`
- Solver: `liblinear`
- Regularisation: `C = 0.1`
- Feature scaling: `StandardScaler`

### 📊 Baseline Model Performance

| Evaluation Metric | Score |
|---|---:|
| Accuracy | 94.07% |
| Precision | 50.93% |
| Recall | 99.16% |
| F1-Score | 67.29% |
| ROC-AUC | 0.9767 |

*Note: These are previously obtained baseline results and should be verified against the final notebook before publication.*

## 💡 Key Business Findings

- 👥 Total customers analysed: **29,094**
- 🛍️ Purchasing customers: **1,791**
- 🚫 Non-purchasing customers: **27,303**
- 📈 Purchase conversion rate: **6.16%**
- 🛒 Customers who added to cart but did not purchase: **1,781**
- ⚠️ Cart abandonment rate among cart users: **49.99%**

## 📊 Power BI Dashboard

The interactive dashboard provides an overview of:

- Customer engagement metrics.
- Product views, cart additions and purchases.
- Purchase vs. non-purchase distribution.
- Cart activity by purchase status.
- Cart abandonment details.
- Conversion and abandonment rates.

## 💼 Business Recommendations

1. Simplify the checkout experience.
2. Investigate payment failures and unexpected checkout costs.
3. Introduce targeted cart abandonment reminders.
4. Provide personalised offers to high-intent customers.
5. Use purchase propensity predictions to improve marketing efficiency.

## 🏁 Conclusion

This project demonstrates how machine learning and business intelligence can be integrated to understand customer behaviour and support business decision-making.

By combining predictive analytics with interactive visualisation, the project provides a foundation for improving customer conversion and reducing cart abandonment.

---

👨‍💻 **Author:** Tavinder Singh
