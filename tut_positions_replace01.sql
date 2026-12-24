
SELECT
    id,
    title,
    min_salary
  FROM
    positions
  ;

REPLACE INTO positions (
    title,
    min_salary
  )
  VALUES
    ('DBA', 170000)
  ;

SELECT
    id,
    title,
    min_salary
  FROM
    positions
  ;

-- Notice that the REPLACE statement means INSERT or REPLACE, not INSERT or UPDATE.
REPLACE INTO positions (
    id,
    min_salary
  )
  VALUES
    (2, 110000)
  ;

SELECT
    id,
    title,
    min_salary
  FROM
    positions
  ;

