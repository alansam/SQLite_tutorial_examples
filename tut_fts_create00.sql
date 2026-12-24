
CREATE VIRTUAL TABLE posts 
  USING FTS5(title, body);

INSERT INTO posts(title, body)
  VALUES
    ('Learn SQlite FTS5', 'This tutorial teaches you how to perform full-text search in SQLite using FTS5'),
    ('Advanced SQlite Full-text Search', 'Show you some advanced techniques in SQLite full-text searching'),
    ('SQLite Tutorial', 'Help you learn SQLite quickly and effectively');

SELECT * FROM posts;

