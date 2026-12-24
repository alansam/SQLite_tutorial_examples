
SELECT json_group_object(name, id)
  FROM
    products
  WHERE
    json_extract (details, '$.category') = 'Shoes'
  ;

