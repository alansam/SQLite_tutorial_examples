
ATTACH DATABASE './chinook_placenames.db' AS pn;

CREATE TABLE IF NOT EXISTS tpn (
    name        TEXT,
    soundslike  TEXT,
    latitude    REAL,
    longitude   REAL
  );

.import -v --csv ./chinook_contacts_placenames.csv tpn

SELECT COUNT(*) AS 'Record count' FROM tpn;

CREATE TABLE IF NOT EXISTS pn.places (
    nr          INTEGER PRIMARY KEY AUTOINCREMENT,
    name        TEXT,
    soundslike  TEXT,
    latitude    REAL,
    longitude   REAL
  );

INSERT INTO pn.places (
    name, soundslike, latitude, longitude
  )
  SELECT
    name, soundslike, latitude, longitude
  FROM
    tpn
  ;

SELECT
    rowid,
    nr                          AS 'Number',
    name                        AS 'Place name',
    soundslike                  AS 'Sounds like',
    format('%10.5f', latitude)  AS 'º Latitude',
    format('%10.5f', longitude) AS 'º Longitude'
  FROM
    pn.places
  ORDER BY
    latitude DESC
  ;

.databases
.schema
.tables

