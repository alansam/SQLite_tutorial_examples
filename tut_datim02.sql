-- date/time using INTEGER storage class.

CREATE TABLE datetime_int (
    d1 int
  )
  ;

INSERT INTO datetime_int (
    d1
  )
  VALUES
    (strftime('%s','now')),
    (strftime('%s','now', 'localtime'))
  ;

SELECT
    d1,
    typeof(d1)
  FROM
    datetime_int
  ;

SELECT
    datetime(d1,'unixepoch')
  FROM
    datetime_int
  ;

