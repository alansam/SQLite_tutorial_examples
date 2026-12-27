
CREATE TABLE cities (
    id    INTEGER NOT NULL,
    name  TEXT NOT NULL
  )
  ;

INSERT INTO cities
    (id, name)
  VALUES
    (1, 'San Jose')
  ;

SELECT rowid, id, name FROM cities;

-- To add the primary key to the cities table, you perform the following steps:

PRAGMA table_info([cities]);

PRAGMA foreign_keys=off;

BEGIN TRANSACTION;

ALTER TABLE cities RENAME TO old_cities;

CREATE TABLE cities (
    id    INTEGER NOT NULL PRIMARY KEY,
    name  TEXT NOT NULL
  )
  ;

INSERT INTO cities 
  SELECT * FROM old_cities;

DROP TABLE old_cities;

COMMIT;

PRAGMA foreign_keys=on;

PRAGMA table_info([cities]);

SELECT rowid, id, name FROM cities;

