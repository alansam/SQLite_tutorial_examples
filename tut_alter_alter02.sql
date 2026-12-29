
SELECT 'ALTER TABLE : Alter column the SQLite way' as Title;

CREATE TABLE users (
    UserId    INTEGER PRIMARY KEY,
    FirstName TEXT NOT NULL,
    LastName  TEXT NOT NULL,
    Email     TEXT NOT NULL,
    Phone     TEXT NOT NULL
  );

CREATE TABLE playlists (
    PlaylistId  INTEGER PRIMARY KEY,
    List        TEXT
  );

CREATE TABLE favorites (
    UserId INTEGER,
    PlaylistId INTEGER,
  FOREIGN KEY (UserId)     REFERENCES users (UserId),
  FOREIGN KEY (PlaylistId) REFERENCES playlists (PlaylistId)
  );

INSERT INTO users (FirstName, LastName, Email, Phone)
  VALUES ('John', 'Doe', 'john.doe@example.com', '408-234-3456');

INSERT INTO playlists (List)
  VALUES ('Personal');

INSERT INTO favorites (UserId, PlaylistId)
  VALUES (1, 1);

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

SELECT * FROM users;

SELECT * FROM playlists;

SELECT * FROM favorites;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

SELECT u.FirstName, u.LastName, u.Email, u.Phone, p.List
  FROM users AS u
  INNER JOIN favorites f ON f.UserId     = u.UserId
  INNER JOIN playlists p ON f.PlaylistId = p.PlaylistId
  ;

SELECT REPLACE('|~|~|~|~|~|~|~|~|', '~', '...oOo...') AS '.';

PRAGMA foreign_keys=off;

BEGIN TRANSACTION;

CREATE TABLE IF NOT EXISTS persons (
    UserId    INTEGER PRIMARY KEY,
    FirstName TEXT NOT NULL,
    LastName  TEXT NOT NULL,
    Email     TEXT NOT NULL
  );

INSERT INTO persons (UserId, FirstName, LastName, Email)
  SELECT UserId, FirstName, LastName, Email 
  FROM users;

DROP TABLE users;

ALTER TABLE persons RENAME TO users;

COMMIT;

PRAGMA foreign_keys=on;

SELECT * FROM users;

SELECT u.FirstName, u.LastName, u.Email, p.List
  FROM users AS u
  INNER JOIN favorites f ON f.UserId     = u.UserId
  INNER JOIN playlists p ON f.PlaylistId = p.PlaylistId
  ;

