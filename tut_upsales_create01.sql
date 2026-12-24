
CREATE TABLE inventory (
    item_id   INTEGER PRIMARY KEY,
    item_name TEXT    NOT NULL,
    quantity  INTEGER NOT NULL
  )
  ;

CREATE TABLE sales (
    sales_id      INTEGER PRIMARY KEY,
    item_id       INTEGER,
    quantity_sold INTEGER,
    sales_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (item_id) REFERENCES inventory (item_id)
  )
  ;

