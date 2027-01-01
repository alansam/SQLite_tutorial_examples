
SELECT 'Function CURRENT_TIMESTAMP' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. CURRENT_TIMESTAMP .';

SELECT
    CURRENT_TIMESTAMP;

SELECT
    'DATETIME(CURRENT_TIMESTAMP, ''localtime'')' 'input',
    DATETIME(CURRENT_TIMESTAMP, 'localtime') 'CURRENT_TIMESTAMP';

CREATE TABLE notes (
    id          INTEGER PRIMARY KEY,
    note        TEXT NOT NULL,
    created_at  TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at  TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
  );

INSERT INTO notes (note)
  VALUES( 'Learn SQLite current_timestamp function')
  RETURNING *;

CREATE TRIGGER update_notes_updated_at
  AFTER UPDATE ON notes
  WHEN old.updated_at <> current_timestamp
  BEGIN
    UPDATE notes
      SET updated_at = CURRENT_TIMESTAMP
      WHERE id = OLD.id;
  END
  ;

UPDATE notes
  SET
    note = 'Learn SQLite current_timestamp'
  WHERE
    id = 1;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT * FROM notes;

