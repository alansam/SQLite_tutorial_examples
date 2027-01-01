
SELECT 'Function DATETIME' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. DATETIME .';

SELECT
    '2024-04-12 12:30:45.789' 'input',
    datetime('2024-04-12 12:30:45.789') result;

SELECT datetime('now');

SELECT datetime('now', 'localtime');

SELECT
    'now -1 day, localtime' 'input',
    datetime('now','-1 day','localtime') result;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

CREATE TABLE referrals (
  id INTEGER PRIMARY KEY,
    source TEXT NOT NULL,
      created_at TEXT DEFAULT CURRENT_TIMESTAMP
      );

INSERT INTO
    referrals (source)
  VALUES
    ('Search Engines'),
    ('Social Network'),
    ('Email');

SELECT
    source,
    created_at
  FROM
    referrals;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    source,
    datetime (created_at, 'localtime') AS created_at
  FROM
    referrals;

