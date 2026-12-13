# Concepts

Checklists by area. Tags show which target role leans on each topic: **Q** = Amazon QuBIT (DS/AS), **E** = UW eScience, **X** = Experian fraud.

## Statistics (`statistics/`)
- [ ] Distributions, CLT, confidence intervals (Q X)
- [ ] Hypothesis testing, p-values, power, multiple testing (Q X)
- [ ] A/B testing: sample size, variance reduction (CUPED), pitfalls (Q)
- [ ] Bayesian basics: priors, posteriors, Bayes for base-rate problems (X)
- [ ] Regression assumptions and diagnostics (Q)

## Machine learning (`machine-learning/`)
- [ ] Bias-variance, regularization (L1/L2) (Q X)
- [ ] Trees, random forest, gradient boosting (XGBoost, LightGBM) (Q X)
- [ ] Imbalanced classification: resampling, class weights, focal loss (X)
- [ ] Metrics: precision/recall, PR-AUC vs ROC-AUC, calibration, cost-based thresholds (X)
- [ ] Anomaly detection: isolation forest, autoencoders (X)
- [ ] Feature engineering for transactional data: velocity, aggregates over windows (X)
- [ ] Explainability: SHAP, partial dependence (Q X)
- [ ] Model monitoring: drift, PSI, backtesting, regression detection (Q X)
- [ ] ML system design: training, serving, CI/CD for models (Q)

## Causal inference (`causal-inference/`)
- [ ] Potential outcomes, confounding, DAGs (Q)
- [ ] Difference-in-differences (Q)
- [ ] Synthetic control (Q)
- [ ] Propensity scores, matching, IPW (Q)
- [ ] Regression discontinuity, instrumental variables (Q)

## Forecasting (`forecasting/`)
- [ ] Decomposition, stationarity, ACF/PACF (Q)
- [ ] ARIMA / ETS (Q)
- [ ] Gradient boosting for time series, lag features (Q)
- [ ] Hierarchical forecasting (many sites rolling up) (Q)
- [ ] Forecast evaluation: MAPE, WAPE, backtesting with rolling origin (Q)

## Optimization (`optimization/`)
- [ ] Linear programming, formulating constraints (Q)
- [ ] Integer programming, scheduling / staffing problems (Q)
- [ ] Solvers: PuLP, OR-Tools (Q)

## GenAI (`genai/`)
- [ ] LLM basics: tokens, context, sampling (Q E)
- [ ] RAG: chunking, embeddings, retrieval evaluation (E Q)
- [ ] Agents and tool use (E Q)
- [ ] Evaluating LLM systems: test sets, LLM-as-judge, regressions (Q E)
- [ ] Responsible AI: bias, privacy, hallucination (E X)
