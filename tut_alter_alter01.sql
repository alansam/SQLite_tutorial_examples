
SELECT 'ALTER TABLE : Add column' as Title;

CREATE TABLE equipment (
    name    TEXT    NOT NULL,
    model   TEXT    NOT NULL,
    Serial  INTEGER NOT NULL UNIQUE
  );

INSERT INTO equipment (name, model, serial)
  VALUES ('HP ZBook 17 G3 Mobile Workstation', 'ZBook', 'SN-2015');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. Equipment .';

SELECT
    name, model, serial
  FROM
    equipment
  ;

.schema equipment

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. Equipment .';

ALTER TABLE equipment 
  ADD COLUMN location TEXT;

UPDATE equipment
  SET location = 'Home Office'
  WHERE Serial = 'SN-2015';

SELECT
    name, model, serial, location
  FROM
    equipment
  ;

.schema equipment

