# E-Commerce Conversion Funnel & Predictive Churn Modeling

## 📌 Project Objective
The goal of this project was to analyze 67.5 million rows of raw e-commerce event logs to identify critical drop-off points in the user journey and build a machine learning model to predict user churn based on session behavior.

## 🧰 Tech Stack
* **Data Engineering:** PostgreSQL (Locally hosted on Arch Linux, bypassed memory limits via direct disk ingestion).
* **Data Wrangling:** SQL (CTEs, conditional aggregation).
* **Data Visualization:** Tableau Public.
* **Predictive Modeling:** Python (Pandas, Scikit-Learn, Seaborn).

## 📊 Business Dashboard
[**[View the Interactive Tableau Dashboard Here]([https://public.tableau.com/app/profile/rudresh.joshi/viz/E-Commerce_Funnel_Analysis/Dashboard1])**]

* **Key Insight:** Identified a massive 85% funnel drop-off between viewing a product and adding it to the cart.

## 🤖 Machine Learning Model (Logistic Regression)
Built a propensity model to predict whether a user will finalize a purchase based on their cart activity. 
* **Recall:** 69% on identifying actual purchasers from highly imbalanced data.
* **Feature Importance Insight:** "Add to Cart" frequency is the absolute strongest indicator of a purchase. Raw "Views" hold almost zero predictive power, and "Removes from Cart" act as a strong signal for immediate churn.
* **Business Recommendation:** Implement an automated marketing trigger that emails a 10% discount to users whose predictive purchase probability drops below 40% after removing an item from their cart.

## 📂 Repository Structure
* `/sql_scripts/`: Contains the DDL for data ingestion and the CTEs used to map the 13.7 million user sessions.
* `/notebooks/`: Contains the Jupyter Notebook (`propensity_model.ipynb`) detailing the Logistic Regression model, confusion matrix, and feature importance extraction.
