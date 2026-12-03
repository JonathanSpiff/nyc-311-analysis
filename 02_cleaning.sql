USE nyc311;

DROP TABLE IF EXISTS clean_311;


CREATE TABLE clean_311 (
  unique_key BIGINT PRIMARY KEY,
  created_date DATETIME NOT NULL,
  closed_date DATETIME NULL,
  due_date DATETIME NULL,
  agency VARCHAR(32) NULL,
  agency_name VARCHAR(255) NULL,
  complaint_type VARCHAR(150) NULL,
  descriptor VARCHAR(255) NULL,
  location_type VARCHAR(150) NULL,
  incident_zip VARCHAR(16) NULL,
  incident_address VARCHAR(255) NULL,
  street_name VARCHAR(150) NULL,
  city VARCHAR(100) NULL,
  borough VARCHAR(50) NULL,
  status VARCHAR(50) NULL,
  open_data_channel_type VARCHAR(50) NULL,
  resolution_description TEXT NULL,
  latitude DECIMAL(10, 7) NULL,
  longitude DECIMAL(10, 7) NULL,
  resolution_hours DECIMAL(10, 2) NULL,
  is_overdue TINYINT(1) NULL,
  INDEX idx_borough (borough),
  INDEX idx_agency (agency),
  INDEX idx_complaint_type (complaint_type),
  INDEX idx_created_date (created_date)
);

INSERT INTO clean_311 (
  unique_key, created_date, closed_date, due_date,
  agency, agency_name, complaint_type, descriptor, location_type,
  incident_zip, incident_address, street_name, city, borough,
  status, open_data_channel_type, resolution_description, latitude, longitude
)
SELECT
  CAST(TRIM(unique_key) AS UNSIGNED),
  STR_TO_DATE(LEFT(TRIM(created_date), 19), '%Y-%m-%dT%H:%i:%s'),
  STR_TO_DATE(LEFT(NULLIF(TRIM(closed_date), ''), 19), '%Y-%m-%dT%H:%i:%s'),
  STR_TO_DATE(LEFT(NULLIF(TRIM(due_date), ''), 19), '%Y-%m-%dT%H:%i:%s'),
  NULLIF(TRIM(agency), ''),
  NULLIF(TRIM(agency_name), ''),
  NULLIF(TRIM(complaint_type), ''),
  NULLIF(NULLIF(TRIM(descriptor), ''), 'N/A'),
  NULLIF(NULLIF(TRIM(location_type), ''), 'N/A'),
  NULLIF(LEFT(TRIM(incident_zip), 10), ''),
  NULLIF(TRIM(incident_address), ''),
  NULLIF(TRIM(street_name), ''),
  UPPER(NULLIF(TRIM(city), '')),
  NULLIF(NULLIF(UPPER(TRIM(borough)), ''), 'UNSPECIFIED'),
  NULLIF(NULLIF(TRIM(status), ''), 'Unspecified'),
  NULLIF(NULLIF(UPPER(TRIM(open_data_channel_type)), ''), 'UNKNOWN'),
  NULLIF(TRIM(resolution_description), ''),
  CAST(NULLIF(TRIM(latitude), '') AS DECIMAL(10, 7)),
  CAST(NULLIF(TRIM(longitude), '') AS DECIMAL(10, 7))
FROM stg_311;


UPDATE clean_311
SET closed_date = NULL
WHERE closed_date < created_date;

UPDATE clean_311
SET
  resolution_hours = ROUND(TIMESTAMPDIFF(MINUTE, created_date, closed_date) / 60.0, 2),
  is_overdue = CASE
    WHEN due_date IS NULL OR closed_date IS NULL THEN NULL
    WHEN closed_date > due_date THEN 1
    ELSE 0
  END;





SELECT
  COUNT(*) AS total_clean_rows,
  COUNT(closed_date) AS valid_closed_rows,
  MIN(resolution_hours) AS min_res_hours,
  ROUND(AVG(resolution_hours), 2) AS avg_res_hours,
  MAX(resolution_hours) AS max_res_hours
FROM clean_311;


SELECT *
FROM clean_311