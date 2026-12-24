
UPDATE products
  SET
    details = json_replace(details, '$.stock', 0)
  WHERE
    id = 1
  ;

SELECT *
  FROM
    products
  WHERE
    id = 1
  ;

