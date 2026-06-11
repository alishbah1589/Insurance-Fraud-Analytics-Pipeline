CREATE DATABASE insurance_analytics;
USE insurance_analytics;
SHOW TABLES;

select count(*) as total_records
from featured_insurance_claims;

select 
	fraud_reported,
    count(*) as total_cases
from featured_insurance_claims
group by fraud_reported;

-- checking the percentage report of cases
select fraud_reported,
	round(count(*)*100 / (select count(*) from featured_insurance_claims),2)
    as percentage
from featured_insurance_claims
group by fraud_reported;

-- Insight:
-- Approximately 24.7% of all claims are fraudulent.
-- Dataset is moderately imbalanced with most claims being legitimate.

-- Fraud group by age reported  
select age_group, fraud_reported,
	count(*) as total_cases
from featured_insurance_claims
group by age_group, fraud_reported
order by age_group;

-- Average Claim Amount by Fraud Status
select fraud_reported,
	round(avg(total_claim_amount),2) as avg_claim_amount
from featured_insurance_claims
group by fraud_reported;

-- Average Claim-Premium Ratio
select 
    fraud_reported,
    round(avg(claim_premium_ratio),2) as avg_ratio
from featured_insurance_claims
GROUP BY fraud_reported;

-- Insight:
-- Fraudulent claims have a higher average claim amount.

-- Insight:
-- Fraudulent claims show a higher claim-to-premium ratio.
-- High claim values relative to premiums may indicate suspicious behavior.
-- Incident Severity vs Fraud
SELECT
    incident_severity,
    fraud_reported,
    COUNT(*) AS total_cases
FROM featured_insurance_claims
GROUP BY incident_severity, fraud_reported
ORDER BY incident_severity;
 
-- Average Claim Amount by Incident Severity
SELECT
    incident_severity,
    ROUND(AVG(total_claim_amount),2) AS avg_claim
FROM featured_insurance_claims
GROUP BY incident_severity
ORDER BY avg_claim DESC;

-- Incident Type vs Fraud
SELECT
    incident_type,
    fraud_reported,
    COUNT(*) AS total_cases
FROM featured_insurance_claims
GROUP BY incident_type, fraud_reported
ORDER BY incident_type;


-- Collision Type vs Fraud
SELECT
    collision_type,
    fraud_reported,
    COUNT(*) AS total_cases
FROM featured_insurance_claims
GROUP BY collision_type, fraud_reported
ORDER BY collision_type;

-- Top 10 Highest Claim Amounts
SELECT
    policy_number,
    incident_type,
    total_claim_amount,
    fraud_reported
FROM featured_insurance_claims
ORDER BY total_claim_amount DESC
LIMIT 10;

-- Top Cities by Fraud Cases
SELECT
    incident_city,
    COUNT(*) AS fraud_cases
FROM featured_insurance_claims
WHERE fraud_reported = 'Y'
GROUP BY incident_city
ORDER BY fraud_cases DESC
LIMIT 10;

-- Top States by Fraud Cases
SELECT
    incident_state,
    COUNT(*) AS fraud_cases
FROM featured_insurance_claims
WHERE fraud_reported = 'Y'
GROUP BY incident_state
ORDER BY fraud_cases DESC;

-- Average Claim Amount by State
SELECT
    incident_state,
    ROUND(AVG(total_claim_amount),2) AS avg_claim
FROM featured_insurance_claims
GROUP BY incident_state
ORDER BY avg_claim DESC;

-- Top Occupations with Fraud
SELECT
    insured_occupation,
    COUNT(*) AS fraud_cases
FROM featured_insurance_claims
WHERE fraud_reported = 'Y'
GROUP BY insured_occupation
ORDER BY fraud_cases DESC
LIMIT 10;

-- top hobbies with fraud 
SELECT
    insured_hobbies,
    COUNT(*) AS fraud_cases
FROM featured_insurance_claims
WHERE fraud_reported = 'Y'
GROUP BY insured_hobbies
ORDER BY fraud_cases DESC
LIMIT 10;