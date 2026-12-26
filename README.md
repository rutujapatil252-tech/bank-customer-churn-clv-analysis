# 🏦 Bank Customer Churn & CLV Risk Analysis Engine

An end-to-end Data Science, Machine Learning, and Business Intelligence project designed to predict bank customer churn, quantify customer risk profiles, and perform **Customer Lifetime Value (CLV)** quadrant segmentation for targeted retention strategies.

Built using **Python**, **SQL**, and **Power BI**, this project follows a complete end-to-end analytics pipeline: raw data ingestion → EDA & cleaning → SQL ETL engine → machine learning modeling (leakage mitigation) → risk & CLV segmentation → interactive dashboard & executive reporting.

---

## 📌 Executive Summary & Business Problem

Customer churn is one of the most critical challenges in retail banking. Retaining existing customers costs significantly less than acquiring new ones. This project provides a full-stack data analytics and predictive pipeline on a dataset of **10,000 bank customers**:

- **SQL ETL Engine**: Ingests, cleans, and executes structured exploratory queries across demographic, behavioral, and financial dimensions.
- **Machine Learning Pipeline**: Trains baseline (Logistic Regression) and production models (**Random Forest Classifier**) achieving an **ROC-AUC of 0.873** and an overall accuracy of **82%**.
- **Data Leakage Mitigation**: Detects and eliminates target leakage caused by post-churn artifact features (e.g. `Complain`).
- **CLV & Risk Quadrant Matrix**: Segments customers into high-risk/high-value, low-risk/high-value, high-risk/low-value, and low-risk/low-value quadrants to drive high-ROI retention campaigns.
- **Interactive BI & Reporting**: Includes automated visualization notebooks, Power BI dashboards (`.pbix`), and executive business reports (`.docx`).

---

## 📈 Results Summary

| Metric | Value |
| --- | --- |
| **Total Customers Analyzed** | 10,000 |
| **Overall Churn Rate** | 20.38% (2,038 customers) |
| **Highest Risk Geography** | Germany (39.95% Churn Rate) |
| **Highest Risk Product Tier** | 3 or 4 Products (>85% Churn Rate) |
| **Top Predictive Model** | Random Forest Classifier |
| **Model Accuracy** | 82.0% |
| **Model ROC-AUC Score** | 0.873 |
| **Primary Churn Driver** | Customer Age (35.1% Importance Weight) |

---

## 💡 Skills Demonstrated

- Data Cleaning & Preprocessing
- Machine Learning & Classification
- Feature Engineering & Importance Analysis
- Data Leakage Detection & Fix
- Risk Quantification & Scoring
- Customer Lifetime Value (CLV) Segmentation
- SQL Database Queries & Aggregations
- Power BI Dashboard Design
- DAX Measures & Slicers
- Executive Business Reporting

---

## 🛠️ Tech Stack

- **Languages**: Python, SQL (MySQL)
- **Data Libraries**: Pandas, NumPy, Scikit-Learn, Matplotlib, Seaborn
- **Business Intelligence**: Power BI, DAX
- **Environment**: Jupyter Notebook / JupyterLab
- **Version Control**: Git, GitHub

---

## 🖼️ Power BI Dashboard & Visualizations

The project includes an interactive Power BI report workbook (`powerbi/customer_churn_report.pbix`) and comprehensive visualization outputs:

### Power BI Dashboard Pages

#### 1. Executive Overview
![Power BI Overview](screenshots/overview.png)

#### 2. Churn Drivers Analysis
![Power BI Churn Drivers](screenshots/churn%20drivers.png)

#### 3. Revenue at Risk & CLV Segmentation
![Power BI Revenue at Risk](screenshots/revenue%20at%20risk.png)

#### 4. Data Quality Insights
![Power BI Data Quality Insights](screenshots/data%20quality%20insights.png)

### Model & Exploratory Visualizations

#### 1. Geographic Churn Rate Distribution
![Churn by Geography](screenshots/churn_by_geography.png)

#### 2. Machine Learning Feature Importances
![Feature Importance](screenshots/feature_importance.png)

#### 3. Model Confusion Matrix
![Confusion Matrix](screenshots/confusion_matrix.png)

### Dashboard Features
- Interactive slicers (Geography, Gender, Product Count, Activity Status)
- Geographic churn concentration maps & bar breakdowns
- Dynamic DAX measures for churn rates, risk distribution, and customer balances
- Financial risk impact indicators highlighting retained vs. churned capital

---

## 📁 Repository Structure

```directory
bank-customer-churn-clv-analysis/
│
├── 📓 notebooks/                      # Jupyter notebooks (Pipeline steps 1-4)
│   ├── 1_customer_churn_analysis.ipynb # Data ingestion, cleaning, & preprocessing
│   ├── 2_model_training.ipynb          # ML model development, evaluation & leakage fix
│   ├── 3_risk_analysis.ipynb          # Risk scoring & CLV quadrant segmentation
│   └── 4_visualization.ipynb          # Exploratory & model evaluation plots
│
├── 🛢️ sql/                            # SQL analytics & database scripts
│   └── churn_data_queries.sql         # MySQL database schema setup & analytics queries
│
├── 📊 data/                           # Datasets & model output summaries
│   ├── raw_customer_data.csv          # Original 10k customer dataset
│   ├── cleaned_customer_data.csv      # Model-ready encoded dataset
│   ├── risk_analysis.csv              # Scored customer risk & CLV output table
│   └── feature_importance.csv         # Feature weight breakdown from Random Forest
│
├── 🖼️ screenshots/                    # High-resolution charts & dashboard figures
│   ├── overview.png                   # Power BI executive overview page
│   ├── churn drivers.png              # Power BI churn drivers page
│   ├── revenue at risk.png            # Power BI revenue at risk & CLV page
│   ├── data quality insights.png      # Power BI data quality insights page
│   ├── churn_by_geography.png         # Geographic churn rate comparison
│   ├── confusion_matrix.png           # Model confusion matrix plot
│   └── feature_importance.png         # Feature importance chart
│
├── 📈 powerbi/                        # Interactive dashboards
│   └── customer_churn_report.pbix     # Interactive Power BI report workbook
│
├── 📄 report/                         # Executive project documentation
│   └── Bank_Churn_CLV_Report.docx     # Executive report & strategic document
│
├── requirements.txt                   # Python environment requirements
├── .gitignore                         # Git exclusion rules
├── LICENSE                            # MIT License
└── README.md                          # Project documentation
```

---

## 📊 Key Findings & Business Insights

1. **Age is the Primary Churn Driver (35.1% Weight)**:
   - Older customers (ages 40–59) exhibit a substantially higher churn rate compared to younger demographics (18–29).
2. **Product Engagement Threshold (23.3% Weight)**:
   - Customers with **3 or 4 bank products** have near-total churn rates (~85–100%), signaling potential product mis-selling or feature overload. Customers with **2 products** show the highest retention rate.
3. **High Account Balance Concentration (9.2% Weight)**:
   - Churned customers hold a higher average account balance (~$91,100) than retained customers (~$72,700), indicating the bank is losing high-value capital.
4. **Geographic Variance (Germany Risk Factor - 6.0% Weight)**:
   - Customers in **Germany** churn at twice the rate (~39.9%) of customers in France (~16.1%) or Spain (~16.6%).
5. **Inactivity Impact (5.8% Weight)**:
   - Non-active members (`IsActiveMember = 0`) churn at a significantly higher rate compared to active account holders.

---

## 🤖 Machine Learning Model Performance

Two primary models were evaluated on an 80/20 train-test split stratified by churn target (`Exited`):

| Metric | Logistic Regression (Baseline) | Random Forest Classifier (Production) |
| :--- | :---: | :---: |
| **Accuracy** | 71.0% | **82.0%** |
| **Recall (Churn Class 1)** | 72.0% | **72.0%** |
| **Precision (Churn Class 1)** | 39.0% | **55.0%** |
| **F1-Score (Churn Class 1)** | 0.51 | **0.62** |
| **ROC-AUC** | 0.780 | **0.873** |

> [!IMPORTANT]
> **Data Leakage Fix**: The `Complain` feature was dropped prior to model training. Because customer complaints were logged concurrently with churn events, including it resulted in trivial artificially inflated metrics. Removing `Complain` ensured true predictive accuracy on pre-churn behavior.

### Top Feature Importances

```text
Age                  ████████████████████████████ 35.1%
NumOfProducts        █████████████████ 23.3%
Balance              ███████ 9.2%
Geography_Germany    █████ 6.0%
IsActiveMember       ████ 5.8%
CreditScore          ███ 4.2%
EstimatedSalary      ███ 4.1%
Point Earned         ███ 4.1%
```

---

## 🛢️ SQL Analytics Pipeline

The SQL script [`sql/churn_data_queries.sql`](sql/churn_data_queries.sql) handles database schema initialization and automated aggregation:

```sql
-- Querying Churn Rate by Geography
SELECT Geography,
       COUNT(*) AS total_customers,
       SUM(Exited) AS churned_customers,
       ROUND(100.0 * SUM(Exited) / COUNT(*), 2) AS churn_rate_pct
FROM customers
GROUP BY Geography
ORDER BY churn_rate_pct DESC;
```

Key SQL metrics extracted:
- **Overall Churn Rate**: **20.38%** (2,038 out of 10,000 customers).
- **Germany Churn Rate**: **39.95%**.
- **3+ Product Churn Rate**: **> 85%**.

---

## 🎯 Risk & CLV Quadrant Segmentation

Customers are categorized into four distinct strategic action quadrants based on predicted churn probability and Customer Lifetime Value:

1. **High Risk / High Value (Priority 1)**: Immediate concierge outreach, VIP fee waivers, and customized loyalty offerings.
2. **Low Risk / High Value (Protect & Nurture)**: Standard cross-selling and relationship management.
3. **High Risk / Low Value (Automated Retention)**: Automated email re-engagement and digital survey workflows.
4. **Low Risk / Low Value (Maintain Efficiency)**: Low-cost automated touchpoints.

### 🏆 Top 10 High-Priority At-Risk Customers (Report Summary)

The table below highlights the top 10 customers prioritized by **Revenue at Risk** ($\text{RevenueAtRisk} = \text{ChurnProbability} \times \text{CLV}$), requiring immediate high-value retention intervention:

| Rank | Age | Account Balance | Estimated Salary | Churn Probability | Customer Lifetime Value (CLV) | Revenue at Risk |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **1** | 38 | $250,898.09 | $81,054.00 | 88.31% | $259,003.49 | **$228,714.70** |
| **2** | 49 | $195,238.29 | $131,083.56 | 92.82% | $208,346.65 | **$193,386.76** |
| **3** | 50 | $201,009.64 | $158,032.50 | 83.06% | $216,812.89 | **$180,083.54** |
| **4** | 48 | $213,146.20 | $75,161.25 | 80.75% | $220,662.33 | **$178,180.87** |
| **5** | 57 | $238,387.56 | $147,964.99 | 70.37% | $253,184.06 | **$178,167.51** |
| **6** | 53 | $187,602.18 | $186,392.99 | 85.87% | $206,241.48 | **$177,092.98** |
| **7** | 41 | $181,461.48 | $187,929.43 | 87.50% | $200,254.42 | **$175,225.06** |
| **8** | 53 | $169,406.33 | $147,311.47 | 94.47% | $184,137.48 | **$173,948.43** |
| **9** | 60 | $185,648.56 | $192,156.54 | 84.22% | $204,864.21 | **$172,545.42** |
| **10** | 41 | $176,845.41 | $166,526.26 | 87.86% | $193,498.04 | **$170,004.70** |


---

## 🚀 Quickstart Guide

### Prerequisites
- Python 3.9+
- Jupyter Notebook / JupyterLab
- MySQL Server (optional, for SQL queries)
- Power BI Desktop (optional, for `.pbix` dashboards)

### Setup & Execution

1. **Clone the Repository**:
   ```bash
   git clone https://github.com/rutujapatil252-tech/bank-customer-churn-clv-analysis.git
   cd bank-customer-churn-clv-analysis
   ```

2. **Install Python Dependencies**:
   ```bash
   pip install -r requirements.txt
   ```

3. **Run Data Analysis & Training Notebooks**:
   ```bash
   jupyter notebook
   ```
   Open and run the notebooks inside `notebooks/` in sequence:
   1. `notebooks/1_customer_churn_analysis.ipynb`
   2. `notebooks/2_model_training.ipynb`
   3. `notebooks/3_risk_analysis.ipynb`
   4. `notebooks/4_visualization.ipynb`

4. **Database Import (MySQL)**:
   Run `sql/churn_data_queries.sql` in MySQL Workbench or via CLI to build and query the database.

---

## 👤 Author

**Rutuja Patil**
- **GitHub**: [@rutujapatil252-tech](https://github.com/rutujapatil252-tech)

---

## 📜 License & Acknowledgments

- **Dataset**: Bank Customer Churn Records dataset (10,000 records).
- **License**: MIT License - free to use, modify, and distribute for educational and portfolio purposes.

