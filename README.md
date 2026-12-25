# HR Analytics: Business Intelligence and Employee Performance Prediction

An end-to-end BI and data mining project on Human Resources data: from a raw CSV file to an operational database, a data warehouse, a Power BI dashboard and machine learning models that predict employee performance.

Mini-project for the Business Intelligence module, Master in Artificial Intelligence and Emerging Technologies (MIATE), Faculté Pluridisciplinaire de Nador, Université Mohammed Premier, 2025/2026.

**Authors:** Khadija Bouchama and Sara Souhail
**Supervisor:** Pr. Anas El Ansari

## Pipeline

```mermaid
flowchart LR
    A[Kaggle CSV] --> B[(OLTP_HR<br>SQL Server)]
    B --> C[SSIS ETL]
    C --> D[(DW_HR<br>Star schema)]
    D --> E[Power BI dashboard]
    D --> F[Python data mining]
```

**Tools:** SQL Server, SQL Server Integration Services (SSIS), Power BI, Python (pandas, scikit-learn, matplotlib, seaborn), Google Colab.

## Repository contents

| File | Description |
|---|---|
| `Kaggle_dataset.csv` | Source data: IBM HR Analytics Employee Attrition & Performance (1,470 employees, 35 columns). |
| `OLTP_HR.sql` | Creates the `OLTP_HR` database and its tables, then fills them from the raw table `RawData_HR`. |
| `DW_HR.sql` | Creates the `DW_HR` data warehouse (3 dimensions and 1 fact table). |
| `Package_ETL_EmployeeAnalytics.dtsx` | SSIS package that loads `OLTP_HR` into `DW_HR`. |
| `Power Bi.png` | Screenshot of the Power BI dashboard. |
| `data_mining_notebook.ipynb` | Data cleaning, outlier analysis, model training and evaluation. |
| `RH_EmployeeAnalytics_rapport.pdf` | Project report (in French). |
| `RH_EmployeeAnalytics_BI.rar` | Archive of the project, including the modeling dataset `HR_dataset.csv` and the outlier plots. |

## 1. Operational database (`OLTP_HR`)

| Table | Content |
|---|---|
| `Employees` | Age, gender, marital status, education, department, job role, job level, business travel, etc. |
| `Satisfactions` | Job, environment and relationship satisfaction, work-life balance, involvement, performance rating. |
| `Compensations` | Monthly income, hourly and daily rates, salary hike, stock options, overtime. |
| `EmployeeAnalytics` | Links the three tables and stores attrition, seniority, promotion, training and career history. |

## 2. Data warehouse (`DW_HR`)

A star schema:

- **Fact table:** `FaitsEmployeeAnalytics`
- **Dimensions:** `DimEmployee`, `DimSatisfaction`, `DimCompensation`

## 3. ETL with SSIS

The package runs four data flows in order: **Employee → Satisfaction → Compensation → Employee_Analytics**.

Each flow reads from `OLTP_HR`, transforms the data, then uses a Lookup to separate new rows (inserted) from existing ones (updated with an OLE DB Command).

Main transformations:

- Missing numeric values replaced with `0`.
- Text such as department, job role and education field converted to uppercase.
- Gender and marital status shortened to their first letter.
- `Attrition` and `OverTime` recoded as `Y` / `N`.
- `BusinessTravel` recoded as `T_R`, `T_F` or `N_T`.

## 4. Power BI dashboard

![Power BI dashboard](Power%20Bi.png)

The dashboard shows:

- Average performance rating (3.15), monthly income (6.50K) and years at company (7.08).
- Number of records by department.
- Average monthly income by department and by job role.
- Years at company by employee.

## 5. Data mining

**Goal:** predict `PerformanceRating` (3 or 4) as a binary classification problem.

1. Load `HR_dataset.csv` (1,042 rows, 13 columns, `;` separator).
2. Check missing values and duplicates.
3. Detect outliers with the IQR method and plot them. They are kept because they are plausible HR values.
4. Remove `PercentSalaryHike` from the features to avoid data leakage.
5. Scale numeric features and one-hot encode `Department` and `JobRole`.
6. Split 80/20 (stratified) and train Logistic Regression and Random Forest.
7. Compare accuracy, precision, recall, F1-score and confusion matrices, and check overfitting.

### Results

| Model | Train accuracy | Test accuracy | Recall for rating 4 |
|---|---|---|---|
| Logistic Regression | 85.11% | 85.17% | 0.00 |
| Random Forest | 100.00% | 85.65% | 0.03 |

The classes are imbalanced: 178 of the 209 test employees have rating 3. Predicting 3 for everyone would already give 85.17% accuracy, so **neither model can reliably identify employees rated 4**. Logistic Regression always predicts the majority class, and Random Forest overfits.

## How to run

1. In SQL Server, run the database and table creation part of `OLTP_HR.sql`. On a first run, skip the initial `ALTER DATABASE` and `DROP DATABASE` statements.
2. Import `Kaggle_dataset.csv` into `OLTP_HR` as a table named `RawData_HR`, then run the `INSERT` statements.
3. Run `DW_HR.sql` (on a first run, skip `DROP DATABASE`).
4. Open the `.dtsx` package in Visual Studio with the SSIS extension, check the two `localhost` connections and execute it.
5. Open the notebook in Google Colab and upload `HR_dataset.csv` (found in the `.rar` archive).

## Known limitations and future work

- The fact-loading query in `OLTP_HR.sql` joins on satisfaction scores, which are not unique per employee. On the Kaggle file this produces 6,518 rows instead of 1,470.
- The modeling dataset and the dashboard cover about 1,040 records, fewer than the 1,470 in the source.
- The dashboard has `(Blank)` categories, which suggests some unmatched relationships.
- Next steps: handle class imbalance (`class_weight='balanced'` or resampling), tune hyperparameters with cross-validation, explain predictions with SHAP and expose the model through an API.
