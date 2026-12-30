
SELECT 'CREATE UNIQUE INDEX' AS 'Title';

CREATE TABLE contacts (
    id    INTEGER PRIMARY KEY,
    name  TEXT NOT NULL,
    email TEXT
  );

CREATE UNIQUE INDEX contact_email
  ON contacts(email);

INSERT INTO contacts(name, email)
  VALUES ('John Doe', 'john@test.com');

INSERT INTO contacts(name, email)
  VALUES ('John Smith', 'john@test.com');

INSERT INTO contacts (name, email)
  VALUES ('Alice', NULL),
         ('Bob', NULL);

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT * FROM contacts;

CREATE TABLE calendars (
    id          INTEGER PRIMARY KEY,
    year        INTEGER NOT NULL,
    month       INTEGER NOT NULL CHECK (month >= 1 and month <=12),
    month_name  TEXT GENERATED ALWAYS AS (
      CASE month
        WHEN  1 THEN 'January'
        WHEN  2 THEN 'February'
        WHEN  3 THEN 'March'
        WHEN  4 THEN 'April'
        WHEN  5 THEN 'May'
        WHEN  6 THEN 'June'
        WHEN  7 THEN 'July'
        WHEN  8 THEN 'August'
        WHEN  9 THEN 'September'
        WHEN 10 THEN 'October'
        WHEN 11 THEN 'November'
        WHEN 12 THEN 'December'
      END
    ) STORED,
    month_abbr  TEXT GENERATED ALWAYS AS (
      CASE month
        WHEN  1 THEN 'Jan'
        WHEN  2 THEN 'Feb'
        WHEN  3 THEN 'Mar'
        WHEN  4 THEN 'Apr'
        WHEN  5 THEN 'May'
        WHEN  6 THEN 'Jun'
        WHEN  7 THEN 'Jul'
        WHEN  8 THEN 'Aug'
        WHEN  9 THEN 'Sep'
        WHEN 10 THEN 'Oct'
        WHEN 11 THEN 'Nov'
        WHEN 12 THEN 'Dec'
      END
    ) STORED
  );

CREATE UNIQUE INDEX calendar_year_month
  ON calendars (year, month);

INSERT INTO calendars (year, month)
  VALUES
    (2024, 1),
    (2024, 2),
    (2024, 3);

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '. . .';

SELECT id, year, month, month_name, month_abbr
  FROM calendars;

INSERT INTO calendars (year, month)
  VALUES (2024, 3);

