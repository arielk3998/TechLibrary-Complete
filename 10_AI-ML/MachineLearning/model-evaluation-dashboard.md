# Model Evaluation Dashboard

**Source of truth:** https://developers.google.com/machine-learning/crash-course/classification/accuracy

## KPIs to track
- Accuracy, precision, recall, F1 (macro and weighted).
- ROC-AUC / PR-AUC depending on class imbalance.
- Calibration metrics (Brier score, reliability curves).
- Drift indicators: population stability index (PSI) and feature statistics.

## Dashboard layout
1. **Overview:** Latest model version, deployment date, owner, approval status.
2. **Confusion matrix:** Interactive filters by segment (region, platform, cohort).
3. **Threshold sweeps:** Show trade-offs when adjusting decision thresholds.
4. **Drift panel:** Compare live input distribution vs training reference.
5. **Alerts:** Feed anomalies into PagerDuty/Jira with severity mapping.

## Implementation tips
- Use consistent dataset splits (train/val/test) and freeze them in object storage.
- Automate metric uploads after each training run.
- Annotate dashboards with release notes so ops teams know which model they're watching.
