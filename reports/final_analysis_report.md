# Zippto Night Owl — Final Analysis Report

## 1. Executive Summary

Zippto launched midnight-to-4 AM delivery across four cities. This analysis evaluates late-night order performance, customer behavior, delivery operations, contribution margin, and the free-delivery experiment.

**Overall finding:** Night orders show strong repeat behavior and better on-time delivery, but night operations generate negative contribution after fixed store costs.

**Recommendation:** Do not expand night operations or offer free delivery universally. Optimize city-level operations and run targeted experiments before scaling.

## 2. Answers to the 12 Business Questions

### Q1. How many cleaned delivered orders are there across all 16 weeks?

**316,981 delivered orders.**

### Q2. What is Net GMV by city since launch?

| City | Net GMV |
|---|---:|
| Bengaluru | ₹32,119,888.75 |
| Mumbai | ₹29,161,024.59 |
| Gurugram | ₹17,013,914.02 |
| Hyderabad | ₹16,812,980.89 |
| **Total** | **₹95,107,808.25** |

Bengaluru ranks first in Net GMV.

### Q3. What share of delivered orders since launch are night orders?

**16.89%**

Night delivered orders: 29,343  
Total delivered orders since launch: 173,726

### Q4. What is AOV for Night vs Day?

| Period | AOV |
|---|---:|
| Day | ₹575.30 |
| Night | ₹475.08 |

Night AOV is lower than Day AOV.

### Q5. What is the on-time delivery percentage for Night vs Day?

| Period | On-Time Delivery |
|---|---:|
| Day | 66.58% |
| Night | 80.31% |

Night delivery has a higher on-time percentage.

### Q6. What is contribution margin per order for Night vs Day?

| Period | Contribution per Order |
|---|---:|
| Day | ₹97.17 |
| Night | -₹22.78 |

Night operations lose money per order after allocating fixed night store costs.

### Q7. Which city has the most negative contribution margin per night order?

| City | Night Contribution per Order |
|---|---:|
| Hyderabad | -₹53.96 |
| Gurugram | -₹52.41 |
| Mumbai | -₹10.43 |
| Bengaluru | -₹2.68 |

Hyderabad has the most negative night contribution per order.

### Q8. What is the Night repeat customer rate?

**85.72%**

Repeat night customers: 7,687  
Total night customers: 8,968

### Q9. What is the refund rate for Night vs Day?

GMV-based refund rate:

| Period | Refund Rate |
|---|---:|
| Day | 1.66% |
| Night | 3.71% |

Night has a higher refund rate.

### Q10. How many duplicate order rows were removed?

**3,702 duplicate rows.**

- 2,155 duplicates identified after city normalization.
- 1,547 cross-source duplicate rows removed.

### Q11. How many raw rows had UTC timestamps?

**102,224 rows** had UTC timestamps marked with `Z`.

These timestamps were converted to IST during cleaning.

### Q12. How did free delivery perform in the experiment?

Night orders per assigned user:

| Group | Night Orders | Assigned Users | Orders per User |
|---|---:|---:|---:|
| Control | 13,589 | 20,902 | 0.6501 |
| Free Delivery | 15,754 | 21,098 | 0.7467 |

Observed lift: **+14.85%**

Additional experiment findings:

- Control conversion: 21.18%
- Free-delivery conversion: 21.53%
- Conversion difference: +0.3531 percentage points
- p-value: 0.3773
- 95% confidence interval: -0.4307 to +1.1369 percentage points
- AOV: Control ₹474.54; Free Delivery ₹475.54
- Contribution before fixed store costs: Control ₹61.98/order; Free Delivery ₹37.26/order

The conversion difference is not statistically significant. Weekly results also suggest that the initial positive lift fades over time, but this is not conclusive evidence of a novelty effect.

## 3. Night Unit Economics

The contribution analysis includes:

- Gross margin on goods: 22%
- Packaging cost: ₹7 per order
- Rider cost based on hourly rates
- Fixed night store cost: ₹2,300 per store per night
- 16 night-enabled stores across four cities
- 57 nights and 912 store-nights

There were 16 zero-order store-nights, costing ₹36,800 in total.

| Metric | Day | Night |
|---|---:|---:|
| Contribution per Order | ₹97.17 | -₹22.78 |
| Total Contribution | ₹14,030,313.76 | -₹668,313.43 |

Night operations generated negative total contribution after fixed store costs.

## 4. CFO Recommendation

1. Do not expand night operations uniformly across all four cities.
2. Prioritize operational improvements in Hyderabad and Gurugram.
3. Review store utilization and fixed costs, especially zero-order store-nights.
4. Avoid universal free delivery because the experiment did not establish a statistically significant conversion improvement and showed lower contribution before fixed store costs.
5. Continue targeted experiments and monitor repeat behavior, order frequency, and contribution margin.

## 5. Data and Methodology Limitations

- Refund analysis identified 5,710 refund rows; 5,677 matched original delivered order IDs and 33 remained unmatched.
- Contribution calculations use delivered-order net revenue and do not fully adjust contribution for matched refund transactions.
- Experiment conversion difference was not statistically significant.
- The apparent weekly decline in experiment lift is suggestive, not conclusive.
- Contribution figures before fixed store costs should not be confused with final night contribution after store-cost allocation.

## 6. Final Conclusion

Night delivery demonstrates customer engagement potential through repeat behavior and stronger on-time performance. However, lower AOV, higher refund rate, and negative contribution after fixed store costs make blanket expansion financially unattractive.

Zippto should focus on improving night unit economics before scaling the service.