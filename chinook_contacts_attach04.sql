
-- alphabetic
SELECT
    rowid                       AS  'RowID',
    nr                          AS  'Number',
    spelt                       AS  'Name *',
    sounded                     AS  'Sounded',
    format('%10.5f', latitude)  AS  'º Latitude',
    format('%10.5f', longitude) AS  'º Longitude'
  FROM
    placenames.names
  ORDER BY
    spelt
  ;

-- northings - latitude
SELECT
    rowid                       AS  'RowID',
    nr                          AS  'Number',
    spelt                       AS  'Name',
    sounded                     AS  'Sounded',
    format('%10.5f', latitude)  AS  'º Latitude *',
    format('%10.5f', longitude) AS  'º Longitude'
  FROM
    placenames.names
  ORDER BY
    latitude DESC
  ;

-- eastings - longitude
SELECT
    rowid                       AS  'RowID',
    nr                          AS  'Number',
    spelt                       AS  'Name',
    sounded                     AS  'Sounded',
    format('%10.5f', latitude)  AS  'º Latitude',
    format('%10.5f', longitude) AS  'º Longitude *'
  FROM
    placenames.names
  ORDER BY
    longitude DESC
  ;

-- reset default output mode
-- .mode qbox --limits on --quote relaxed --sw auto --textjsonb on

