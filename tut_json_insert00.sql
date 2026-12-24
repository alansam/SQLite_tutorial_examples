
UPDATE products
  SET
    details = json_insert (details, '$.stock', 10)
  WHERE
    id = 1
  ;

SELECT *
  FROM
    products
  WHERE
    id = 1
  ;

