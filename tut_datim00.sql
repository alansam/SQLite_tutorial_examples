-- date/time using TEXT storage class.
-- ISO8601 date/time format is:
-- YYYY-MM-DD HH:MM:SS.SSS

CREATE TABLE datetime_text(
    d1 text, 
    d2 text
  )
  ;

SELECT datetime('now');

SELECT datetime('now','localtime');

INSERT INTO datetime_text (d1, d2)
  VALUES
    (datetime('now'),
    datetime('now', 'localtime'))
  ;

SELECT
    d1,
    typeof(d1),
    d2,
    typeof(d2)
  FROM
    datetime_text
  ;

