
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
    ('Full Stack Developer', 140000)
  ;

SELECT
    id,
    title,
    min_salary
  FROM
    positions
  ;

