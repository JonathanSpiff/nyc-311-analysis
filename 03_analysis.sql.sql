SELECT
  complaint_type,
  COUNT(*) AS total_complaints,
  ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM clean_311), 2) AS pct_of_total
FROM clean_311
GROUP BY complaint_type
ORDER BY total_complaints DESC
LIMIT 10;


SELECT
  COALESCE(borough, 'Unknown') AS borough,
  COUNT(*) AS total_complaints,
  COUNT(closed_date) AS closed_complaints,
  ROUND(COUNT(closed_date) * 100.0 / COUNT(*), 1) AS closure_rate_pct,
  ROUND(AVG(resolution_hours), 1) AS avg_resolution_hours
FROM clean_311
GROUP BY borough
ORDER BY total_complaints DESC;


SELECT
  agency,
  MAX(agency_name) AS agency_name,
  COUNT(*) AS total_tickets,
  ROUND(COUNT(closed_date) * 100.0 / COUNT(*), 1) AS closure_rate_pct,
  ROUND(AVG(resolution_hours), 1) AS avg_resolution_hours,
  ROUND(AVG(is_overdue) * 100.0, 1) AS overdue_pct
FROM clean_311
GROUP BY agency
ORDER BY total_tickets DESC
LIMIT 10;


SELECT
  borough,
  COUNT(*) AS total_tickets,
  ROUND(AVG(resolution_hours), 2) AS avg_resolution_hours
FROM clean_311
WHERE borough IS NOT NULL
  AND complaint_type = (
    SELECT complaint_type
    FROM clean_311
    GROUP BY complaint_type
    ORDER BY COUNT(*) DESC
    LIMIT 1
  )
GROUP BY borough
ORDER BY avg_resolution_hours ASC;



SELECT
  agency,
  COUNT(*) AS tickets,
  ROUND(AVG(resolution_hours), 1) AS avg_hours,
  ROUND(AVG(is_overdue) * 100.0, 1) AS overdue_pct
FROM clean_311
GROUP BY agency
ORDER BY tickets DESC
LIMIT 8;


SELECT
  COALESCE(open_data_channel_type, 'Unknown') AS channel,
  COUNT(*) AS tickets,
  ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM clean_311), 1) AS pct_share,
  ROUND(AVG(resolution_hours), 1) AS avg_hours
FROM clean_311
GROUP BY open_data_channel_type
ORDER BY tickets DESC;




WITH borough_ranked AS (
  SELECT
    borough,
    complaint_type,
    COUNT(*) AS tickets,
    DENSE_RANK() OVER (PARTITION BY borough ORDER BY COUNT(*) DESC) AS rnk
  FROM clean_311
  WHERE borough IS NOT NULL
  GROUP BY borough, complaint_type
)
SELECT borough, rnk, complaint_type, tickets
FROM borough_ranked
WHERE rnk <= 2
ORDER BY borough, rnk;





