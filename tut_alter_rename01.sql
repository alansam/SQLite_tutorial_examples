
SELECT 'ALTER TABLE RENAME COLUMN : Prior to SQLite V3.25.0' as Title;

DROP TABLE IF EXISTS Locations;

CREATE TABLE Locations (
    LocationId  INTEGER PRIMARY KEY,
    Address     TEXT NOT NULL,
    City        TEXT NOT NULL,
    State       TEXT NOT NULL,
    Country     TEXT NOT NULL
  );

INSERT INTO Locations (Address, City, State, Country)
  VALUES ('3960 North 1st Street', 'San Jose', 'CA', 'USA');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. Locations .';

SELECT * FROM Locations;

.schema Locations

-- .+... 0 ...+... 0 ...+... 0 ...+... 0 ...+... 0 ...+... 0 ...+... 0 ...+... 0

BEGIN TRANSACTION;

CREATE TABLE LocationsTemp(
    LocationId  INTEGER PRIMARY KEY,
    Street      TEXT NOT NULL,
    City        TEXT NOT NULL,
    State       TEXT NOT NULL,
    Country     TEXT NOT NULL
  );

INSERT INTO LocationsTemp (Street, City, State, Country)
  SELECT Address, City, State, Country
  FROM Locations;

DROP TABLE Locations;

ALTER TABLE LocationsTemp 
  RENAME TO Locations;

COMMIT;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. Altered .';

SELECT * FROM Locations;

.schema Locations

