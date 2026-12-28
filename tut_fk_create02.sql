
SELECT 'Foreign Key Constraint : RESTRICT' AS 'Title';

-- enable foreign key constraints
PRAGMA foreign_keys = ON;
PRAGMA foreign_keys;

DROP TABLE IF EXISTS supplier_groups;

CREATE TABLE IF NOT EXISTS supplier_groups (
    group_id    INTEGER PRIMARY KEY,
    group_name  TEXT    NOT NULL
  );

INSERT INTO supplier_groups
    (group_id, group_name)
  VALUES
    (1, 'Domestic'),
    (2, 'Global'),
    (3, 'One-Time');

SELECT * FROM supplier_groups;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

DROP TABLE IF EXISTS suppliers;

CREATE TABLE IF NOT EXISTS suppliers (
    supplier_id   INTEGER PRIMARY KEY,
    supplier_name TEXT    NOT NULL,
    group_id      INTEGER,
    FOREIGN KEY (group_id)
      REFERENCES supplier_groups (group_id) 
        ON UPDATE RESTRICT
        ON DELETE RESTRICT
  );

INSERT INTO suppliers (supplier_name, group_id)
  VALUES  ('XYZ Corp', 1),
          ('ABC Corp', 3),
          ('HP', 2);

SELECT * FROM suppliers;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

SELECT
    s.supplier_name AS 'Supplier',
    g.group_name    AS 'Group'
  FROM suppliers AS s
--INNER JOIN supplier_groups AS g USING (group_id)
  INNER JOIN supplier_groups AS g ON g.group_id = s.group_id
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

DELETE FROM supplier_groups 
  WHERE group_id = 1;

SELECT * FROM suppliers;

SELECT * FROM supplier_groups;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

DELETE FROM suppliers
  WHERE group_id = 1;

DELETE FROM supplier_groups 
  WHERE group_id = 1;

SELECT * FROM suppliers;

SELECT * FROM supplier_groups;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

SELECT
    s.supplier_name AS 'Supplier',
    g.group_name    AS 'Group'
  FROM suppliers AS s
  INNER JOIN supplier_groups AS g USING (group_id)
--INNER JOIN supplier_groups AS g ON g.group_id = s.group_id
  ;

