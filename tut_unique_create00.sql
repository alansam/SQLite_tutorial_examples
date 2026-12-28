
SELECT 'Constraint : UNIQUE' AS 'Title';

CREATE TABLE contacts (
    contact_id  INTEGER PRIMARY KEY,
    first_name  TEXT,
    last_name   TEXT,
    email       TEXT NOT NULL UNIQUE
  );

INSERT INTO contacts (first_name, last_name, email)
  VALUES ('John', 'Doe', 'john.doe@gmail.com');

SELECT * FROM contacts;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

INSERT INTO contacts (first_name, last_name, email)
  VALUES  ('Johnny', 'Doe', 'john.doe@gmail.com'),
          ('Johnny-Johnny', 'Ooh', 'johnny-johnny@ooh.com');

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

INSERT INTO contacts (first_name, last_name, email)
  VALUES  ('Johnny', 'Doe', 'johnny.doe@gmail.com'),
          ('Johnny-Johnny', 'Ooh', 'johnny-johnny@ooh.com');

SELECT * FROM contacts;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

CREATE TABLE shapes(
    shape_id          INTEGER PRIMARY KEY,
    background_color  TEXT,
    foreground_color  TEXT,
    UNIQUE  (background_color, foreground_color)
  );

INSERT INTO shapes (background_color, foreground_color)
  VALUES  ('red', 'green');

SELECT * FROM shapes;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

INSERT INTO shapes (background_color, foreground_color)
  VALUES ('red', 'blue');

SELECT * FROM shapes;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

INSERT INTO shapes (background_color, foreground_color)
  VALUES ('red', 'green');

SELECT * FROM shapes;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

CREATE TABLE lists  (
    list_id INTEGER PRIMARY KEY,
    email   TEXT UNIQUE
  );

INSERT INTO lists (email)
  VALUES  (NULL),
          (NULL);

SELECT * FROM lists;

