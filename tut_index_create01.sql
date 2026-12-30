
SELECT 'CREATE INDEX : Multicolumn' AS 'Title';

CREATE INDEX idx_contacts_name 
ON contacts (first_name, last_name);

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. SELECT 1 .';

SELECT * FROM contacts
  WHERE
    first_name = 'John';

EXPLAIN QUERY PLAN 
  SELECT * FROM contacts
    WHERE
      first_name = 'John';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. SELECT 2 .';

SELECT * FROM contacts
  WHERE
    first_name = 'John' AND last_name = 'Doe';

EXPLAIN QUERY PLAN 
  SELECT * FROM contacts
    WHERE
      first_name = 'John' AND last_name = 'Doe';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. SELECT 3 .';

SELECT * FROM contacts
  WHERE
    last_name = 'Doe';

EXPLAIN QUERY PLAN 
  SELECT * FROM contacts
    WHERE
      last_name = 'Doe';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. SELECT 4 .';

SELECT * FROM contacts
  WHERE
    last_name = 'Doe' OR first_name = 'John';

EXPLAIN QUERY PLAN 
  SELECT * FROM contacts
    WHERE
      last_name = 'Doe' OR first_name = 'John';

