### Q1. Check duplicate complaint IDs
SELECT complaint_id, COUNT(*) AS duplicate_count
FROM complaints
GROUP BY complaint_id
HAVING COUNT(*) > 1;

### Q2. Check missing company names
SELECT *
FROM complaints
WHERE company_name IS NULL
   OR TRIM(company_name) = '';

### Q3. What is the total number of complaints?
SELECT 
    COUNT(*) AS total_complaints
FROM complaints;

### Q4. What are the monthly complaint trends?
SELECT
    DATE_FORMAT(date_received, '%Y-%m') AS complaint_month,
    COUNT(*) AS total_complaints
FROM complaints
GROUP BY DATE_FORMAT(date_received, '%Y-%m')
ORDER BY complaint_month;

### Q5. How many complaints are received for each financial product?
SELECT
    financial_product,
    COUNT(*) AS total_complaints
FROM complaints
GROUP BY financial_product
ORDER BY total_complaints DESC;

### Q6. What are the most frequently reported issues?
SELECT
    issue_category,
    COUNT(*) AS complaint_count
FROM complaints
GROUP BY issue_category
ORDER BY complaint_count DESC;

### Q7. Which companies have the most complaints?
SELECT
    company_name,
    COUNT(*) AS total_complaints
FROM complaints
GROUP BY company_name
ORDER BY total_complaints DESC;

### Q8. How many complaints come from each customer state?
SELECT
    state,
    COUNT(*) AS total_complaints
FROM complaints
GROUP BY state
ORDER BY total_complaints DESC;

### Q9. What percentage of complaints received a timely response?
SELECT
    ROUND(
        SUM(
            CASE
                WHEN LOWER(TRIM(timely_response)) = 'yes'
                THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS timely_response_percentage
FROM complaints;

### Q10. What is the average response time?
SELECT
    ROUND(
        AVG(
            DATEDIFF(
                date_company_responded,
                date_received
            )
        ),
        2
    ) AS average_response_days
FROM complaints
WHERE date_company_responded IS NOT NULL;

### Q11. Open vs Closed complaints
SELECT
    response_status,
    COUNT(*) AS complaint_count
FROM complaints
GROUP BY response_status
ORDER BY complaint_count DESC;

### Q12. Complaints received by submission channel
SELECT
    submission_channel,
    COUNT(*) AS complaint_count
FROM complaints
GROUP BY submission_channel
ORDER BY complaint_count DESC;

### Q13. Average response time by company
-- Calculate timely response percentage
-- Exclude pending responses

SELECT
    ROUND(
        SUM(
            CASE
                WHEN LOWER(TRIM(timely_response)) = 'yes'
                THEN 1
                ELSE 0
            END
        ) * 100.0
        /
        NULLIF(
            SUM(
                CASE
                    WHEN LOWER(TRIM(timely_response)) IN ('yes', 'no')
                    THEN 1
                    ELSE 0
                END
            ),
            0
        ),
        2
    ) AS timely_response_percentage
FROM complaints;


