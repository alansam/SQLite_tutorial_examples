
SELECT
    name,
    json_extract (details, '$.price') AS price
  FROM
    products
  ;

