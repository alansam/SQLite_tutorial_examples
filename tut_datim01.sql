-- date/time using REAL storage class.

CREATE TABLE datetime_real (
    d1 real
  )
  ;

INSERT INTO datetime_real
  (
    d1
  )
  VALUES
    (julianday('now')),
    (julianday('now', 'localtime'))
  ;

SELECT
    d1,
    typeof(d1)
  FROM
    datetime_real
  ;

SELECT
    date(d1),
    time(d1)
  FROM
  datetime_real
  ;

