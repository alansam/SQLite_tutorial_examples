
SELECT
    name
  FROM
    products
  WHERE
    json_extract (details, '$.category') = 'Electronics'
  ;

