
SELECT 'INDEX Show' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. PRAGMA list .';

PRAGMA index_list('contacts');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. PRAGMA info .';

PRAGMA index_info('idx_contacts_email');

PRAGMA index_info('idx_contacts_name');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. SELECT index .';

SELECT
    type, 
    name, 
    tbl_name, 
    sql
  FROM
    sqlite_master
  WHERE
    type = 'index';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. DROP index .';

DROP INDEX idx_contacts_name;

