
SELECT 'Describe Tables' AS 'Title';
-- expects to be working with chinook.db

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. .schema albums .';

.schema albums

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. PRAGMA table_info .';

-- Default of .mode qbox is better
-- .header on
-- .mode column

PRAGMA table_info('albums');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. SELECT SQL .';

SELECT sql 
  FROM sqlite_schema 
  WHERE name = 'albums';

