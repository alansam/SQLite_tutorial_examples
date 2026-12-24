
SELECT json_group_array(name)
  FROM
    products
  WHERE
    json_extract (details, '$.category') = 'Shoes'
  ;

