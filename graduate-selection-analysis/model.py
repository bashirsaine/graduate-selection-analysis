"""
Which signals predict placement, alone and together?

1. AUC per signal: if you rank candidates by this one score, how often does a placed
   candidate rank above an unplaced one? 0.5 = coin flip, 1.0 = perfect.
2. Logistic regression with all signals at once: does each signal still add anything
   once the others are known? Scores are standardised, so coefficients are comparable.

Run: pip install pandas scikit-learn statsmodels && python model.py
"""
import pandas as pd
import statsmodels.api as sm
from sklearn.metrics import roc_auc_score

d = pd.read_csv("data/placement.csv")
y = (d.status == "Placed").astype(int)
d["work_experience"] = (d.workex == "Yes").astype(int)
d["female"] = (d.gender == "F").astype(int)

labels = {"ssc_p": "School (Class 10)", "hsc_p": "Higher secondary (Class 12)",
          "degree_p": "Undergraduate degree", "etest_p": "Employability test",
          "mba_p": "MBA score", "work_experience": "Work experience"}

print("Single-signal AUC")
for col, name in labels.items():
    print(f"  {name:30s} {roc_auc_score(y, d[col]):.2f}")

scores = ["ssc_p", "hsc_p", "degree_p", "etest_p", "mba_p"]
X = (d[scores] - d[scores].mean()) / d[scores].std()
X["work_experience"] = d.work_experience
X["female"] = d.female
model = sm.Logit(y, sm.add_constant(X)).fit(disp=0)

print("\nAll signals together (logistic regression)")
print(model.summary2().tables[1][["Coef.", "P>|z|"]].round(3).to_string())
print(f"\nPseudo R-squared: {model.prsquared:.2f}")

placed = d[y == 1]
academic = (placed.ssc_p + placed.hsc_p + placed.degree_p) / 3
print(f"Correlation of academic average with salary (placed only): {academic.corr(placed.salary):.2f}")

rate_f = y[d.female == 1].mean()
rate_m = y[d.female == 0].mean()
print(f"Adverse impact ratio, women vs men: {rate_f / rate_m:.2f} (four-fifths rule flags below 0.80)")
