
ATTACH DATABASE './chinook_contacts.db' AS contacts;

CREATE TABLE contacts.people (
    first_name  TEXT,
    last_name   TEXT
  );

INSERT INTO contacts.people
  SELECT
    firstName,
    lastName
  FROM customers;

SELECT *
  FROM contacts.people;

.databases

.tables

