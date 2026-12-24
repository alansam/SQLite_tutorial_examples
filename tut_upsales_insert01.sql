
INSERT INTO
  inventory (
    item_id,
    item_name,
    quantity
  )
  VALUES
    (1, 'Item A', 100),
    (2, 'Item B', 150),
    (3, 'Item C', 200)
  ;

INSERT INTO
  sales (
    item_id,
    quantity_sold
  )
  VALUES
    (1, 20),
    (1, 30),
    (2, 25),
    (3, 50)
  ;

