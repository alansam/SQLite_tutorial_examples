
SELECT 'Triggers : BEFORE INSERT' AS 'Title';

DROP TABLE IF EXISTS leads;

CREATE TABLE IF NOT EXISTS leads (
    id          INTEGER PRIMARY KEY,
    first_name  TEXT NOT NULL,
    last_name   TEXT NOT NULL,
    phone       TEXT NOT NULL,
    email       TEXT NOT NULL,
    source      TEXT NOT NULL
  );

DROP TRIGGER IF EXISTS validate_email_before_insert_leads;

CREATE TRIGGER IF NOT EXISTS validate_email_before_insert_leads 
  BEFORE INSERT ON leads
  BEGIN
    SELECT
      CASE
        WHEN NEW.email NOT LIKE '%_@__%.__%' THEN
          RAISE (ABORT,'Invalid email address')
      END;
  END;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. RAISE ABORT .';

INSERT INTO leads ( first_name, last_name, email, phone )
  VALUES ('John', 'Doe', 'jjj', '4089009334');

INSERT INTO leads (first_name, last_name, email, phone, source )
  VALUES ('John', 'Doe', 'john.doe@sqlitetutorial.net', '4089009334','online');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    first_name,
    last_name,
    email,
    phone,
    source
  FROM
    leads;

.schema

