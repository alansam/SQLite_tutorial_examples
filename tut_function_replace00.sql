
SELECT 'Function REPLACE' AS 'Title';

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. REPLACE .';

SELECT
    'replace all occurences of "mat" with "rug"' input,
    'The cat sat on the mat, mat, mat in the corner of the room.' 'source string',
    replace(
      'The cat sat on the mat, mat, mat in the corner of the room.',
      'mat',
      'rug'
    ) result;

CREATE TABLE contacts (
    contact_id  INTEGER PRIMARY KEY,
    first_name  TEXT NOT NULL,
    last_name   TEXT NOT NULL,
    phone       TEXT NOT NULL
  );

INSERT INTO
    contacts (first_name, last_name, phone)
  VALUES
    ('John', 'Doe',  '410-555-0168'),
    ('Lily', 'Bush', '410-444-9862');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT
    first_name,
    last_name,
    phone
  FROM
    contacts;

UPDATE contacts
  SET
    phone = replace(phone, '410', '+1-410');

SELECT
    first_name,
    last_name,
    phone
  FROM
    contacts;

