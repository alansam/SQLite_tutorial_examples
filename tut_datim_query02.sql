-- date/time using INTEGER storage class.

SELECT
    d1                        'TimeStamp',
    typeof(d1)                'Type',
    datetime(d1, 'unixepoch') 'Date-Time'
  FROM
    datetime_int
  ;

