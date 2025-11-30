# Statistical Validation Slice Matrix

Use this matrix to prove that statistical claims (ML metrics, experimentation results, scientific findings) hold up across relevant axes.

| Slice | Description | Evidence Required | Owner |
| --- | --- | --- | --- |
| Power & Sample Adequacy | Verify minimum detectable effect, variance assumptions, and achieved power. | Power analysis notebook + parameter table. | Statistician |
| Calibration | Ensure predicted probabilities match observed frequencies (Brier, reliability diagrams). | Calibration plots + metrics; thresholds documented. | ML Scientist |
| Drift & Stability | Test against historical windows / segments to surface distribution shift. | KS/AD tests, PSI, rolling metrics. | Data Scientist |
| Fairness / Segment Parity | Evaluate sensitive attributes or business-critical cohorts. | Disaggregated metrics + disparity bounds. | Responsible AI |
| Multiple Testing Controls | Account for sequential tests or broad hypothesis families. | Adjusted p-values (Bonferroni, BH, etc.) + decision log. | Experiment Owner |
| Reproducibility | Independent rerun on another seed, environment, or dataset slice. | Notebook hash + environment spec + rerun metrics. | QA |

## Workflow
1. Define target metric(s) and experiment objective.
2. Fill in each slice row with data sources, scripts, and pass/fail criteria.
3. Attach visualization outputs (plots, tables) to the experiment record.
4. Block publication or release if any slice fails; document remediation actions.
5. Store the completed matrix in the project docs folder and reference it from `_META/UPDATE_LOG.md`.

Pair this matrix with `Guides/math-proof-review-template.md` for theoretical claims and with AI/ML evaluation matrices when experiments rely on automation.
