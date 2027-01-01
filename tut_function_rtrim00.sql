
SELECT 'Function RTRIM' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. RTRIM .';

SELECT
    'rtrim(''SQLite   '')' input,
    rtrim('SQLite   ') result;

SELECT
    'rtrim(''500USD'', ''USD'')' input,
    rtrim('500USD', 'USD') amount;

