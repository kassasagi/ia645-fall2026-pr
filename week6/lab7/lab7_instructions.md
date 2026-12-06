# Lab 7 — End-to-End Detection Pipeline

**Course:** IA 645 — Data Analytics for Cybersecurity  
**Instructor:** Aaron Liske | aliske1@emich.edu  
**Week:** 6  
**Points:** 45  
**Due:** Check Canvas for exact due date

---

## Objective

Build a complete security data detection pipeline connecting all course tools, and produce a professional security analysis report documenting your methodology and findings.

## Background

This lab is the capstone of the course's lab sequence. You will connect everything you have learned — SQLite for storage and hunting, Python and pandas for processing, statistical and ML-based detection, and visualization — into a single cohesive pipeline applied to the full course dataset. The output is a professional security analysis report that could reasonably be delivered to a security operations team.

## Dataset

`week6/datasets/security_events/security_events.db — all tables`

## Requirements


### Part 1 — Data Ingestion and Validation

- Load security_events.db — all four tables
- Validate record counts and schema
- Document the dataset: time range, number of unique users, unique IPs, event type distribution
- Identify and handle any data quality issues found

### Part 2 — SQL Threat Hunting

- Run a minimum of 5 threat hunting queries of your choice against the dataset
- At least one query must JOIN two or more tables
- At least one query must use the threat_intel table
- Document each query, its rationale, and its results

### Part 3 — Statistical Detection

- Apply z-score anomaly detection to at least one numeric column
- Apply off-hours detection to auth_log
- Produce at least 2 visualizations of your statistical findings
- Document anomalies found with specific records, timestamps, and users involved

### Part 4 — ML Detection

- Engineer at least 3 features from the dataset
- Train a classifier of your choice on the engineered features
- Evaluate with confusion matrix, precision, recall, F1
- Document model performance and interpret results in a security context

### Part 5 — Professional Security Report

- Write a complete security analysis report with the following sections:
-   - Executive Summary (non-technical, 1 paragraph): what did you find and how serious is it?
-   - Methodology: what tools and techniques did you use and why?
-   - Findings: each significant finding documented with evidence
-   - Attack Chain Reconstruction: the most complete attack chain you can build from the evidence
-   - MITRE ATT&CK Mapping: map at least 3 findings to specific techniques
-   - Recommendations: what should the security team do in response?
-   - Appendix: all queries, code, and visualizations referenced in the report

---

## Submission

- Complete security analysis report (Word or PDF) — this IS the primary deliverable
- Your completed Jupyter notebook (.ipynb) with all pipeline code executed
- The report should be written as if delivered to a real security operations team — professional tone, specific evidence, actionable recommendations
- Minimum length: 6 pages excluding appendix

Submit via Canvas as a single zip or upload each file separately. All files must be submitted before the due date.

---

## Grading Rubric

| Component | Points |
|-----------|--------|
| Data ingestion and validation — complete and documented | 5 |
| SQL hunting — 5+ queries, JOIN and threat intel requirements met | 10 |
| Statistical detection — z-score and off-hours, visualizations | 10 |
| ML detection — features engineered, classifier trained and evaluated | 10 |
| Security report — executive summary, methodology, findings, recommendations | 10 |
| **Total** | **45** |

---

## AI Use Policy

AI tools may be used to help with code syntax and debugging. Your security report — especially the executive summary, findings narrative, attack chain reconstruction, and recommendations — must be your own original analysis. These sections will be evaluated for analytical thinking that reflects your specific dataset findings, not generic security advice.

---

*All materials are for enrolled IA 645 students only.*