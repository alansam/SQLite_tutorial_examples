
DROP TABLE IF EXISTS people;

CREATE TABLE people (
    person_id   INTEGER PRIMARY KEY,
    first_name  TEXT NOT NULL,
    last_name   TEXT NOT NULL
  )
  ;

INSERT INTO people (
    person_id, first_name, last_name
  )
  VALUES
    ( 9223372036854775807, 'Johnathan', 'Smith' )
  ;

SELECT rowid, first_name, last_name
  FROM people
  ;

INSERT INTO people (first_name, last_name)
  VALUES
    ('William', 'Gate')
  ;

SELECT rowid, first_name, last_name
  FROM people
  ;

