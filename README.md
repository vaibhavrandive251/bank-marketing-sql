# Bank Marketing SQL Project

## Project Objective
Analyze a bank marketing dataset using SQL to identify factors affecting term deposit subscriptions.

## Dataset
- Source: Kaggle ([Bank Marketing Dataset](https://www.kaggle.com/datasets))  
- Rows: ~45,000+  
- Columns: age, job, marital, education, default, balance, housing, loan, contact, day, month, duration, campaign, pdays, previous, poutcome, deposit

## Tools Used
- MySQL  
- MySQL Workbench (GUI & Queries)

## Key Analysis
- Verified data import and integrity  
- Explored subscription rates by:
  - Job  
  - Education  
  - Housing loan  
- Analyzed average balance and call duration for subscribed vs non-subscribed customers  
- Identified top months with highest subscriptions

## Insights
- Certain jobs & education levels have higher subscription rates  
- Longer call durations slightly increase subscription likelihood  
- Housing loan status affects term deposit subscription

## Files
- `bank_data.csv` → Original dataset  
- `bank_project.sql` → Database + Table + optional CSV import  
- `analysis_queries.sql` → Queries for data verification & analysis