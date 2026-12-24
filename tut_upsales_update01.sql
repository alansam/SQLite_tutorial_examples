
SELECT * FROM sales;

SELECT * FROM inventory;

UPDATE inventory
  SET
    quantity = quantity - daily.qty
    FROM (
        SELECT
          SUM(quantity_sold) AS qty,
          item_id
          FROM
            sales
          GROUP BY
            item_id
      ) AS daily
    WHERE
      inventory.item_id = daily.item_id
  ;

SELECT * FROM inventory;

