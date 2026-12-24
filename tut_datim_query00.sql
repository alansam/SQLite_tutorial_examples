-- date/time using TEXT storage class.

SELECT
    d1,
    d2,
    timediff(d2, d1) 'TZ-diff'
  FROM
    datetime_text
  ;

SELECT
    d1            AS 'D1-TimeStamp',
    typeof(d1)    AS 'D1-type',
    date(d1)      AS 'D1-Date',
    time(d1)      AS 'D1-Time',
    datetime(d1)  AS 'D1-DateTime',
    julianday(d1) AS 'D1-Julian',
    unixepoch(d1) AS 'D1-UNIX Epoch'
  FROM
    datetime_text
  ;

SELECT
    d2            AS 'D2-TimeStamp',
    typeof(d2)    AS 'D2-type',
    date(d2)      AS 'D2-Date',
    time(d2)      AS 'D2-Time',
    datetime(d2)  AS 'D2-DateTime',
    julianday(d2) AS 'D2-Julian',
    unixepoch(d2) AS 'D2-UNIX Epoch'
  FROM
    datetime_text
  ;

