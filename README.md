# Rossmann 6-Week Sales Forecasting

Forecasts daily sales for 1,115 Rossmann stores up to 6 weeks ahead, to support staff and stock planning.

## Data

[Rossmann Store Sales](https://www.kaggle.com/c/rossmann-store-sales) (Kaggle): 1,017,209 daily records from January 2013 to July 2015. The data files are not included in this repository.

## Tools

SQL Server, Python (pandas, NumPy, LightGBM, Matplotlib), Power BI.

## Approach

1. Loaded and checked the data in SQL Server, then explored it with SQL.
2. Cleaned missing competition and Promo2 fields in Python.
3. Built calendar, promotion, competition, lag and rolling-average features. Lagged sales are at least 42 days old, and same-day customer counts are excluded.
4. Split by date and compared LightGBM with two baselines.

## Exploration findings

- Weekday promotion days averaged about 39% higher sales than non-promotion days.
- The uplift was smaller for store type b (20%) than for types a, c and d (38 to 42%).
- December was the strongest month.
- These are associations, not proof of cause.

## Results

Test period: 20 June to 31 July 2015 (open days with sales), not used for training or tuning.

| Model | MAE | WAPE | Bias |
|---|---|---|---|
| Promotion-aware average | 740.1 | 10.60% | +2.21% |
| LightGBM | 653.7 | 9.37% | +1.27% |

LightGBM's error was about 12% lower than the baseline.

On the validation period (9 May to 19 June 2015), WAPE was 8.83% for LightGBM, 10.89% for the promotion-aware average and 18.51% for a seasonal naive forecast.

LightGBM also beat the promotion-aware average in three earlier 6-week windows (WAPE 8.61 to 10.60% against 11.40 to 13.00%). The number of trees was chosen on the validation period, so these checks are not fully independent.

## Error analysis

- WAPE by store type: a 9.36%, b 7.84%, c 9.46%, d 9.49%.
- Promotion days: 8.74%. Other days: 10.01%.
- Median store WAPE: 9.09%.
- Hardest store: 909, with 47.86% WAPE and -31.10% bias. The model missed a large sales spike in late June and under-forecast again in the third week of July. There are no scored days for part of early to mid July. The cause has not been established.

## Dashboard

![Dashboard](dashboard_o<img width="1405" height="811" alt="Screenshot 2026-12-13 150330" src="https://github.com/user-attachments/assets/de65c13f-31d1-45f1-ac4e-2dfe58ea1b01" />

## Limitations

- Sudden, store-specific changes in demand are forecast poorly.
- The target is sales revenue, not product units.
- Results come from one retail chain in 2013 to 2015.
- Forecasts assume promotions, holidays and opening days are known in advance.

## 👤 Author
Bimal Deep

B.Tech — Materials Science & Engineering Indian Institute of Technology Kanpur
