USE nyc311;

DROP TABLE IF EXISTS stg_311;

CREATE TABLE stg_311 (
  unique_key VARCHAR(255),
  created_date VARCHAR(255),
  closed_date VARCHAR(255),
  agency VARCHAR(255),
  agency_name VARCHAR(255),
  complaint_type VARCHAR(255),
  descriptor VARCHAR(255),
  descriptor_2 VARCHAR(255),
  location_type VARCHAR(255),
  incident_zip VARCHAR(255),
  incident_address VARCHAR(255),
  street_name VARCHAR(255),
  cross_street_1 VARCHAR(255),
  cross_street_2 VARCHAR(255),
  intersection_street_1 VARCHAR(255),
  intersection_street_2 VARCHAR(255),
  address_type VARCHAR(255),
  city VARCHAR(255),
  landmark TEXT,
  facility_type VARCHAR(255),
  status VARCHAR(255),
  due_date VARCHAR(255),
  resolution_description TEXT,
  resolution_action_updated_date VARCHAR(255),
  community_board VARCHAR(255),
  council_district VARCHAR(255),
  police_precinct VARCHAR(255),
  bbl VARCHAR(255),
  borough VARCHAR(255),
  x_coordinate_state_plane VARCHAR(255),
  y_coordinate_state_plane VARCHAR(255),
  open_data_channel_type VARCHAR(255),
  park_facility_name VARCHAR(255),
  park_borough VARCHAR(255),
  vehicle_type VARCHAR(255),
  taxi_company_borough VARCHAR(255),
  taxi_pick_up_location VARCHAR(255),
  bridge_highway_name VARCHAR(255),
  bridge_highway_direction VARCHAR(255),
  road_ramp VARCHAR(255),
  bridge_highway_segment TEXT,
  latitude VARCHAR(255),
  longitude VARCHAR(255),
  location VARCHAR(255)
);





LOAD DATA INFILE '/var/lib/mysql-files/nyc311_2026_10.csv'
INTO TABLE stg_311
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES;





SELECT 
  COUNT(*) AS total_rows, 
  COUNT(DISTINCT unique_key) AS distinct_keys 
FROM stg_311



SELECT 
  MIN(created_date) AS min_created, 
  MAX(created_date) AS max_created 
FROM stg_311;



SELECT status, COUNT(*) AS n 
FROM stg_311 
GROUP BY status 
ORDER BY n DESC;


SELECT open_data_channel_type, COUNT(*) AS n 
FROM stg_311 
GROUP BY 1 
ORDER BY n DESC;


SELECT borough, COUNT(*) AS n 
FROM stg_311 
GROUP BY 1 
ORDER BY n DESC;


SELECT
  SUM(closed_date = '' OR closed_date IS NULL) AS no_closed_date,
  SUM(closed_date <> '' AND closed_date < created_date) AS closed_before_created
FROM stg_311;

SELECT *
FROM stg_311




