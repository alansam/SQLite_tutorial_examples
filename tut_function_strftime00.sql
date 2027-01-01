
SELECT 'Function STFTIME' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. STFTIME .';

SELECT strftime('%s','now');

SELECT '%d 2018-10-11' AS 'day',     strftime('%d','2018-10-11') AS result;

SELECT '%m 2018-10-11' AS 'month',   strftime('%m','2018-10-11') AS result;

SELECT '%Y 2018-10-11' AS 'year',    strftime('%Y','2018-10-11') AS result;

SELECT '%H 10:20:30'   AS 'hours',   strftime('%H','10:20:30')   AS result;

SELECT '%M 10:20:30'   AS 'minutes', strftime('%M','10:20:30')   AS result;

SELECT '%S 10:20:30'   AS 'seconds', strftime('%S','10:20:30')   AS result;

SELECT '%J 2018-10-11 10:20:30' AS 'Julian day', strftime('%J','2018-10-11 10:20:30') AS result;

SELECT '%j 2018-10-11' AS 'day of year',  strftime('%j','2018-10-11') AS result;

SELECT '%w 2018-10-11' AS 'day of week',  strftime('%w','2018-10-11') AS result;

SELECT '%W 2018-10-11' AS 'week of year', strftime('%W','2018-10-11') AS result;

SELECT '%f 2018-10-11 10:20:30.999' 'fractional seconds', strftime('%f','2018-10-11 10:20:30.999') AS result;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. STFTIME .';

CREATE TABLE employees (
    id          INTEGER PRIMARY KEY NOT NULL,
    name i      VARCHAR(255) NOT NULL,
    joined_date TEXT NOT NULL
  );

INSERT INTO employees (name, joined_date)
  VALUES
      ('John Doe', '2018-01-05'),
      ('Jane Doe', '2019-02-10');

SELECT * FROM employees;

SELECT
    id,
    name,
    strftime ('%Y', '2024-04-11') - strftime ('%Y', joined_date) AS years_of_service
  FROM
    employees
  ;

