
CREATE TABLE people (
    first_name  TEXT NOT NULL,
    last_name   TEXT NOT NULL
  )
  ;

INSERT INTO people (
    first_name,
    last_name
  )
  VALUES
    ('John', 'Doe')
  ;

SELECT
    rowid   AS rowid,
    _rowid_ AS _rowid_,
    oid     AS oid,
    first_name,
    last_name
  FROM
    people
  ;

