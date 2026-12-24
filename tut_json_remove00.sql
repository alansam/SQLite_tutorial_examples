
UPDATE products
  SET
    details = json_remove(details, '$.stock')
  WHERE
    id = 1
  ;

SELECT *
  FROM
    products
  WHERE
    id = 1
  ;

