
SELECT 'ALTER TABLE : Table Name' as Title;

CREATE TABLE devices (
    name    TEXT    NOT NULL,
    model   TEXT    NOT NULL,
    Serial  INTEGER NOT NULL UNIQUE
  );

INSERT INTO devices (name, model, serial)
  VALUES ('HP ZBook 17 G3 Mobile Workstation', 'ZBook', 'SN-2015');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. Devices .';

SELECT * FROM devices;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. Equipment .';

ALTER TABLE devices
  RENAME TO equipment;

SELECT
    name,
    model,
    serial
  FROM
    equipment
  ;

