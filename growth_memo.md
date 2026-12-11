# PesaPap Growth Memo

**To:** Head of Growth, PesaPap  
**From:** Data Analytics Team  
**Subject:** Growth, transaction activity and onboarding experiment  
**Date:** 11 December 2026

## Result
The analysis summarises the user base by county and acquisition channel, transaction activity by month and product, customer activity segments, RFM profiles and signup-cohort retention. The A/B test compares the conversion rate of users assigned to the simplified onboarding screen (B) with the existing screen (A). The notebook reports group sizes, conversion rates, relative lift, a 95% confidence interval for the difference in conversion rates, and a chi-square test.

## Impact
The KPI scorecard helps the Growth team monitor acquisition, transaction value, average transaction value, conversion and retention. Product and channel breakdowns can identify where transaction activity is concentrated. RFM and cohort analysis help distinguish active customers from one-time users and identify retention patterns.

## Recommendation
Use the experiment results in the notebook to make the onboarding decision. Roll out the simplified screen only if group assignment is balanced, the estimated improvement is practically meaningful, and the statistical evidence supports a positive effect. If the confidence interval includes no difference or the p-value is not below the selected 0.05 threshold, continue testing rather than claiming a proven uplift.

## Caveats
All data are simulated, not real PesaPap customer records. The experiment was generated with target conversion probabilities of 11% for A and 14% for B; random variation affects the observed results. The synthetic dataset does not establish real-world causality or predict future performance. Cohorts with limited follow-up are incomplete and should not be compared directly with mature cohorts. The SQL questions in this project are provisional pending confirmation against the official Assignment 5 task sheet.
