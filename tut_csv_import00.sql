
SELECT 'Import Table from CSV file' AS 'Title';

.mode csv

.import city.csv cities

.mode qbox

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. .schema cities .';

.schema cities

SELECT 
    name, 
    population
  FROM 
    cities;

DROP TABLE IF EXISTS cities;

CREATE TABLE cities (
    name        TEXT NOT NULL,
    population  INTEGER NOT NULL 
  );

-- For the next section we strip 1st line from city.csv
-- using (e.g.) one of the following commands:
-- awk 'NR>1' city.csv > city_no_header.csv
-- tail -n +2 city.csv > city_no_header.csv
-- sed '1d' city.csv > city_no_header.csv

.mode csv

.import city_no_header.csv cities

.mode qbox

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. .schema cities .';

.schema cities

SELECT 
    name, 
    population
  FROM 
    cities;

