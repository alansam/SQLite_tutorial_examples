
CREATE TABLE
  ranks (
    id   INTEGER PRIMARY KEY AUTOINCREMENT,
    rank TEXT NOT NULL
  )
  ;

CREATE TABLE
  suits (
    id   INTEGER PRIMARY KEY AUTOINCREMENT,
    suit TEXT NOT NULL
  )
  ;

INSERT INTO
  ranks (rank)
  VALUES
    (' 2'),
    (' 3'),
    (' 4'),
    (' 5'),
    (' 6'),
    (' 7'),
    (' 8'),
    (' 9'),
    ('10'),
    (' J'),
    (' Q'),
    (' K'),
    (' A')
  ;

INSERT INTO
  suits (suit)
  VALUES
    ('Clubs'),
    ('Diamonds'),
    ('Hearts'),
    ('Spades')
  ;

