
SELECT 'Triggers : AFTER UPDATE' AS 'Title';

DROP TABLE IF EXISTS lead_logs;

CREATE TABLE IF NOT EXISTS lead_logs (
    id          INTEGER PRIMARY KEY,
    old_id      INTEGER,
    new_id      INTEGER,
    old_phone   TEXT,
    new_phone   TEXT,
    old_email   TEXT,
    new_email   TEXT,
    user_action TEXT,
    created_at  TEXT
  );

DROP TRIGGER IF EXISTS log_contact_after_update;

CREATE TRIGGER IF NOT EXISTS log_contact_after_update 
   AFTER UPDATE ON leads
      WHEN old.phone <> new.phone
        OR old.email <> new.email
      BEGIN
        INSERT INTO lead_logs (
            old_id,
            new_id,
            old_phone,
            new_phone,
            old_email,
            new_email,
            user_action,
            created_at
          )
          VALUES
          (
            old.id,
            new.id,
            old.phone,
            new.phone,
            old.email,
            new.email,
            'UPDATE',
            DATETIME('NOW')
          );
      END;

UPDATE leads
  SET 
    last_name = 'Smith'
  WHERE
    id = 1;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT * FROM leads;

SELECT * FROM lead_logs;

UPDATE leads
  SET 
    phone = '4089998888',
    email = 'john.smith@sqlitetutorial.net'
  WHERE
    id = 1;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT * FROM leads;

SELECT
    old_phone,
    new_phone,
    old_email,
    new_email,
    user_action
  FROM
    lead_logs;

.schema

