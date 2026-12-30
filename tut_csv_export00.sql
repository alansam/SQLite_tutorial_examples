
SELECT 'Export Table from CSV file' AS 'Title';

.headers on

.mode csv

.output city_export.csv

SELECT 
    name, 
    population
  FROM 
    cities;

.mode qbox

-- Or; direct from command line:
-- sqlite3 -header -csv tut_cities.db "select * from cities;" > ./city_export.csv

