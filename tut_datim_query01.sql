-- date/time using REAL storage class.

SELECT
    d1                      'TimeStamp',
    typeof(d1)              'Type',
    date(d1)                'Date',
    time(d1)                'Time',
    datetime(d1, 'subsec')  'DateTime'
  FROM
    datetime_real
  ;

