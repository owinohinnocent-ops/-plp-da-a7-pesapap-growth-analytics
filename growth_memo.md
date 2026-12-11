# PesaPap Growth Analytics – Growth Memo

**To:** Head of Growth, PesaPap  
**Subject:** Growth performance and onboarding experiment  
**Analysis basis:** Synthetic project dataset

## Result

The analysis combines user sign-up information, transaction activity and the onboarding experiment. The accompanying notebook builds the SQLite database, calculates the KPI scorecard, summarizes RFM segments and cohort retention, and compares conversion in experiment groups A and B. Refer to the notebook's displayed outputs for the exact metric values and statistical test results.

## Impact

The KPI scorecard provides a concise view of acquisition and transaction activity. RFM segmentation helps distinguish users by recency, frequency and monetary value, while the cohort table shows how activity changes across signup cohorts. The experiment analysis estimates whether the simplified onboarding screen (group B) is associated with a different conversion rate from the existing experience (group A).

## Recommendation

Use the KPI, RFM and cohort findings to identify where users are being acquired and where engagement may be weakening. Do not roll out the simplified onboarding screen solely because its observed conversion rate is higher. Make the decision using the experiment's group-balance check, conversion-rate difference, relative lift, chi-square result and 95% confidence interval together. If the evidence is inconclusive, continue testing with a larger sample before making a full rollout decision.

## Caveats

- The dataset is synthetic and was generated for learning; it does not represent actual PesaPap customers or business performance.
- The SQL business questions in `sql/queries.sql` are provisional because the exact official questions (a)–(h) were not available in the materials used to prepare this project. Replace them if an official list was provided separately.
- Statistical significance does not by itself establish business importance. Interpret the estimated effect alongside its confidence interval and practical implications.
- Transaction amounts should not be labelled as a particular currency unless the assignment brief explicitly defines the currency.
