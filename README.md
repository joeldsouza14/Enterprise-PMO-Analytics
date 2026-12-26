# Enterprise PMO Analytics Dashboard

## Project Overview

An end-to-end business analytics project designed to support
enterprise Project Management Office (PMO) decision-making
through financial monitoring, resource utilisation, schedule
performance and risk governance.

## Business Objectives

- Monitor project portfolio health and delivery performance.
- Identify budget overruns and profitability trends.
- Evaluate resource utilisation and milestone performance.
- Prioritise projects requiring management intervention.
- Enable data-driven executive decision-making.

## Tools and Technologies

- Microsoft Excel – Dataset preparation
- SQL (MariaDB/MySQL) – Database and analytical queries
- Python – Pandas, NumPy, Matplotlib and Seaborn
- Power BI – Data modelling, DAX and interactive dashboards

## Dataset

The project uses a synthetic enterprise dataset covering
50 projects across Healthcare, FinTech, Banking and
Financial Services.

| Dataset | Records |

| Projects | 50 |
| Financials | 300 |
| Resources | 300 |
| Milestones | 200 |
| Risks | 100 |
| Total | 950 |

## Key Business Findings

| KPI | Result |
| Total Projects | 50 |
| Red Status Projects | 8 |
| Delayed Projects | 32 |
| Total Budget | €5.02M |
| Actual Cost | €5.10M |
| Cost Overrun | €79,920 |
| Total Revenue | €10.79M |
| Total Profit | €5.70M |
| Profit Margin | 52.77% |
| Billable Utilisation | 80.74% |
| Overdue Milestones | 26 |
| Milestone On-Time Rate | 34.09% |
| Active Risks | 63 |
| Active High Risks | 13 |

## Project Prioritisation Model

A Python-based weighted scoring framework was developed
to identify projects requiring management attention.

| Component | Weight |
| Cost Overrun | 35% |
| Schedule Delay | 30% |
| Resource Utilisation Shortfall | 20% |
| Active High Risks | 15% |

The framework generates a priority score between 0 and 100.
Project P037 recorded the highest intervention priority
score of 86.28.

This is a rule-based decision-support framework rather
than a predictive machine learning model.

## Power BI Dashboard

The interactive dashboard consists of four report pages:

1. Executive Overview
2. Financial Performance
3. Resource & Schedule
4. Risk & Governance

## Repository Structure

- [01_Data](01_Data) – Excel dataset
- [02_SQL](02_SQL) – Database schema and analytical queries
- [03_Python](03_Python) – Python analytics and prioritisation
- [04_PowerBI](04_PowerBI) – Power BI dashboard and priority scores

## Business Recommendations

- Prioritise management intervention for high-scoring projects.
- Investigate significant project-level cost overruns.
- Improve milestone planning and delivery governance.
- Monitor resource allocation and utilisation regularly.
- Strengthen mitigation plans for active high-severity risks.

## Skills Demonstrated

Business Analysis | PMO Governance | Financial Analytics |
SQL | Python | Power BI | DAX | Data Modelling |
Risk Management | Executive Reporting

## Disclaimer

This project uses synthetic data for educational and
professional portfolio purposes. It does not contain
confidential client or employer information.

## Dashboard Previews

### 1. Executive Overview

![Executive Overview](06_Dashboard_Previews/01_Executive_Overview.png)

### 2. Financial Performance

![Financial Performance](06_Dashboard_Previews/02_Financial_Performance.png)

### 3. Resource & Schedule

![Resource and Schedule](06_Dashboard_Previews/03_Resource_Schedule.png)

### 4. Risk & Governance

![Risk and Governance](06_Dashboard_Previews/04_Risk_Governance.png)

## Author

Joel Dsouza

MSc Business Analytics – University of Limerick, Ireland

Business Analyst | PMO Professional | 6+ Years of Experience
