
SELECT 'Foreign Key Constraint : default' AS 'Title';

CREATE TABLE suppliers (
    supplier_id   INTEGER PRIMARY KEY,
    supplier_name TEXT    NOT NULL,
    group_id      INTEGER NOT NULL
  );

CREATE TABLE supplier_groups (
    group_id    INTEGER PRIMARY KEY,
    group_name  TEXT    NOT NULL
  );

INSERT INTO suppliers
    (supplier_name, group_id)
  VALUES
    ('HP', 2);

INSERT INTO supplier_groups
    (group_name)
  VALUES
    ('Domestic'),
    ('Global'),
    ('One-Time');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

SELECT supplier_id AS 'S sid', supplier_name AS 'S Supplier', group_id AS 'S gid'
  FROM suppliers;

SELECT group_id AS 'SG gid', group_name AS 'SG Group'
  FROM supplier_groups;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

DROP TABLE suppliers;

-- enable foreign key constraints
PRAGMA foreign_keys = ON;
PRAGMA foreign_keys;

CREATE TABLE suppliers (
    supplier_id   INTEGER PRIMARY KEY,
    supplier_name TEXT    NOT NULL,
    group_id      INTEGER NOT NULL,
    FOREIGN KEY (group_id)
      REFERENCES supplier_groups (group_id) 
  );

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

INSERT INTO suppliers
    (supplier_name, group_id)
  VALUES
    ('HP', 2);

SELECT supplier_id AS 'S sid', supplier_name AS 'S Supplier', group_id AS 'S gid'
  FROM suppliers;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

SELECT
    s.supplier_id   AS 's_ID',
    s.supplier_name AS 'Supplier',
    s.group_id      AS 'g_ID',
    g.group_name    AS 'Group'
  FROM suppliers AS s
  INNER JOIN supplier_groups AS g USING (group_id)
--INNER JOIN supplier_groups AS g ON g.group_id = s.group_id
  ;

SELECT group_id AS 'SG gid', group_name AS 'SG Name'
  FROM supplier_groups;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

-- Should cause: FOREIGN KEY constraint failed
INSERT INTO suppliers
    (supplier_name, group_id)
  VALUES 
    ('ABC Inc.', 4);

SELECT supplier_id AS 'S sid', supplier_name AS 'S Name', group_id AS 'S gid'
  FROM suppliers;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

-- add new supplier group
INSERT INTO supplier_groups
    (group_id, group_name)
  VALUES
    (4, 'Partner');

SELECT group_id AS 'SG gid', group_name AS 'SG Name'
  FROM supplier_groups;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

-- retry suppliers insert
INSERT INTO suppliers
    (supplier_name, group_id)
  VALUES 
    ('ABC Inc.', 4);

SELECT supplier_id AS 'S sid', supplier_name AS 'S Name', group_id AS 'S gid'
  FROM suppliers;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

SELECT
    s.supplier_id   AS 's_ID',
    s.supplier_name AS 'Supplier',
    s.group_id      AS 'g_ID',
    g.group_name    AS 'Group'
  FROM suppliers AS s
--INNER JOIN supplier_groups AS g USING (group_id)
  INNER JOIN supplier_groups AS g ON g.group_id = s.group_id
  ;

