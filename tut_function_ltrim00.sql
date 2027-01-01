
SELECT 'Function LTRIM' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. LTRIM .';

SELECT
    'ltrim(''  SQLite'')' input,
    ltrim('  SQLite') result;

SELECT
    'ltrim(''$599.99'', ''$'')' input,
    ltrim('$599.99', '$') amount;

