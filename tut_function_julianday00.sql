
SELECT 'Function JULIANDAY' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. JULIANDAY .';

SELECT
    '2024-04-11' 'input',
    julianday('2024-04-11') julian_day

SELECT
    '2024-04-11 12:30:45' 'input',
    julianday('2024-04-11 12:30:45') julian_day;

SELECT
    '2024-04-11, start of day' 'input',
    julianday('2024-04-11', 'start of day') julian_day;

SELECT
    '2024-04-11 12:30:45, +03:00' 'input',
    julianday('2024-04-11 12:30:45', '+03:00') julian_day;

SELECT
    'julianday(''2024-02-25'') - julianday(''2024-03-01'')' 'input',
    julianday('2024-02-25') - julianday('2024-03-01') day_count;

