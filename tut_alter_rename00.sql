
SELECT 'ALTER TABLE RENAME COLUMN' as Title;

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

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. Locations .';

ALTER TABLE Locations
  RENAME COLUMN Address TO Street;

SELECT * FROM Locations;

.schema Locations

