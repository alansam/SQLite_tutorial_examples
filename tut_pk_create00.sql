
CREATE TABLE countries (
    country_id  INTEGER PRIMARY KEY,
    name        TEXT NOT NULL
  )
  ;

CREATE TABLE languages (
    language_id INTEGER,
    name        TEXT NOT NULL,
    PRIMARY KEY (language_id)
  )
  ;

CREATE TABLE country_languages (
    country_id  INTEGER NOT NULL,
    language_id INTEGER NOT NULL,
    PRIMARY KEY (country_id, language_id),
    FOREIGN KEY (country_id) REFERENCES countries (country_id) 
      ON DELETE CASCADE ON UPDATE NO ACTION,
    FOREIGN KEY (language_id) REFERENCES languages (language_id) 
      ON DELETE CASCADE ON UPDATE NO ACTION
  )
  ;

INSERT INTO countries
    (country_id, name)
  VALUES
    (1, 'United Kingdom'),
    (2, 'France'),
    (3, 'Spain'),
    (4, 'Mexico'),
    (5, 'Australia'),
    (6, 'New Zeland'),
    (7, 'Canada'),
    (8, 'United States')
  ;

SELECT country_id, name FROM countries;

INSERT INTO languages
    (name)
  VALUES
    ('English'),
    ('French'),
    ('Spanish'),
    ('Gaelic'),
    ('Welsh')
  ;

SELECT language_id, name FROM languages;

INSERT INTO country_languages
    (country_id, language_id)
  VALUES
    (1, 1),
    (1, 4),
    (1, 5),
    (2, 2),
    (3, 3),
    (4, 3),
    (5, 1),
    (6, 1),
    (7, 1),
    (7, 2),
    (8, 1)
  ;

SELECT country_id, language_id FROM country_languages;

SELECT
    cl.country_id   AS 'c_Id',
    c.name          AS 'Country',
    cl.language_id  AS 'l_Id',
    l.name          AS 'Language'
  FROM
    country_languages AS cl
  INNER JOIN
    countries AS c
      ON cl.country_id  = c.country_id
  INNER JOIN
    languages AS l
      ON cl.language_id = l.language_id
  ORDER
    BY l.language_id, c.country_id
  ;

PRAGMA table_info([countries]);

PRAGMA table_info([languages]);

PRAGMA table_info([country_languages]);

