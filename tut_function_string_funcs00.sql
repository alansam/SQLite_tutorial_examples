
SELECT 'String Functions' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. String Functions';

SELECT
    'INSTR(''SQLite String Functions'', ''Functions'')' 'input',
    INSTR('SQLite String Functions','Functions') Position;

SELECT
    'LENGTH(''SQLite'')' 'input',
    LENGTH('SQLite');

SELECT
    'LOWER(''String Functions'')' 'input',
    LOWER('String Functions');

SELECT 
    'LTRIM('' SQLite '')' 'input',          LTRIM(' SQLite ') Trimmed,
    'LENGTH('' SQLite '')' 'input',         LENGTH(' SQLite ') LengthBefore,
    'LENGTH(LTRIM('' SQLite ''))' 'input',  LENGTH(LTRIM(' SQLite ')) LengthAfter;

SELECT
    'RTRIM('' SQLite '')' 'input',          RTRIM(' SQLite ') 'Trimmed',
    'LENGTH('' SQLite '')' 'input',         LENGTH(' SQLite ') LengthBefore,
    'LENGTH(RTRIM('' SQLite ''))' 'input',  LENGTH(RTRIM(' SQLite ')) LengthAfter;

SELECT 
    'REPLACE(''These are string functions'', ''These'', ''Those'')' 'input',
    REPLACE('These are string functions', 'These', 'Those') 'Replaced';

SELECT 
    'SUBSTR(''SQLite String Functions'', 1, 6)' 'input',
    SUBSTR('SQLite String Functions', 1, 6) result;

SELECT 
    'TRIM('' SQLite '')' 'input', TRIM(' SQLite ') trimmed;

SELECT
    'UPPER(''String Functions'')' input,
    UPPER('String Functions') result;

SELECT
    '''Concatenation '' || ''Operator''' input,
    'Concatenation ' || 'Operator' 'Concatenation Operator ||';

SELECT
    'concat(''Hello'', '','', '' '', ''World'', ''!'')' input,
    concat('Hello', ',', ' ', 'World','!') message;

