-- memory database

ATTACH DATABASE ':memory:' AS forget;

CREATE TABLE IF NOT EXISTS forget.menot (
    id    INTEGER PRIMARY KEY AUTOINCREMENT,
    name  TEXT,
    count REAL
  );

INSERT INTO forget.menot (
    name,
    count
  )
  VALUES
    ('ten comma one', 10.1),
    ('five comma two-five', 5.25),
    ('one two one two', 1212.0)
  ;

SELECT
    rowid AS 'RowID',
    id    AS 'ID',
    name  AS 'Name',
    count AS 'Count'
  FROM forget.menot
  ;

.databases

.tables

