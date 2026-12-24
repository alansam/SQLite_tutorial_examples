
CREATE TABLE IF NOT EXISTS positions (
    id          INTEGER PRIMARY KEY,
    title       TEXT NOT NULL,
    min_salary  NUMERIC
  )
  ;

INSERT INTO positions (
    title,
    min_salary
  )
  VALUES
    ('DBA',       120000),
    ('Developer', 100000),
    ('Architect', 150000)
  ;

SELECT
    id,
    title,
    min_salary
  FROM
    positions;

