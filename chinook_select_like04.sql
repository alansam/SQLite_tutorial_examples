
CREATE TABLE tut_t (
    tut_c TEXT
  )
  ;

INSERT INTO tut_t (tut_c)
VALUES
  ('10% increase'),
  ('10 times decrease'),
  ('100% vs. last year'),
  ('20% increase next year')
  ;

SELECT * FROM tut_t;

SELECT tut_c
  FROM tut_t
  WHERE tut_c LIKE '%10%%'
  ;

SELECT tut_c
  FROM tut_t
  WHERE tut_c LIKE '%10\%%' ESCAPE '\'
  ;

