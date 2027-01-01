
SELECT 'Function UNIXEPOCH' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. UNIXEPOCH .';

SELECT
    'unixepoch(''2024-04-11'')' 'input',
    unixepoch('2024-04-11') result;

SELECT
    'unixepoch(''2024-04-11 15:30:20.45'', ''subsec'')' 'input',
    unixepoch('2024-04-11 15:30:20.45','subsec') result;

SELECT
    'unixepoch(''2014-04-11'') - unixepoch(''2014-04-10'')' 'input',
    unixepoch('2014-04-11') - unixepoch('2014-04-10') result;

